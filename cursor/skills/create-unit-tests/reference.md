# Unit Test Patterns Reference

> Opinionated for **NestJS + Jest**. Adapt to your stack if different.

## Project Setup (defaults)

- **Framework**: NestJS + Jest
- **Test location**: Co-located `*.spec.ts` next to source
- **Jest config**: typically `rootDir: src`, `testRegex: .*\.spec\.ts$`
- **Import paths**: follow `{{CONVENTIONS_DOC}}` — usually either `{{SRC_ROOT}}` prefix (e.g. `src/prisma/prisma.service`) or a path alias (e.g. `@src/...`). Use whichever the existing test files in the repo use.

## NestJS Testing Module

```typescript
import { Test, TestingModule } from '@nestjs/testing';
import { MyService } from './my.service';
// Import path style: match whatever {{CONVENTIONS_DOC}} / existing tests use
import { OrmService } from '{{SRC_ROOT}}orm/orm.service';

describe('MyService', () => {
  let service: MyService;
  let orm: { model: { method: jest.Mock } };

  beforeEach(async () => {
    orm = {
      model: { method: jest.fn().mockResolvedValue([]) },
    };

    const module: TestingModule = await Test.createTestingModule({
      providers: [
        MyService,
        { provide: OrmService, useValue: orm },
      ],
    }).compile();

    service = module.get<MyService>(MyService);
    jest.clearAllMocks();
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });

  describe('methodName', () => {
    it('should ...', async () => {
      // arrange
      orm.model.method.mockResolvedValue(mockData);
      // act
      const result = await service.methodName();
      // assert
      expect(result).toEqual(expected);
      expect(orm.model.method).toHaveBeenCalledWith(/* ... */);
    });
  });
});
```

## Mocking Patterns

### ORM (nested models)

```typescript
orm = {
  resourceA: {
    findMany: jest.fn().mockResolvedValue([]),
    findUnique: jest.fn(),
    create: jest.fn(),
  },
  resourceB: { /* ... */ },
};
```

### Config objects

```typescript
mockAppConfig = {
  get: jest.fn((key: string) => {
    if (key === 'FOO') return 'foo-value';
    if (key === 'BAR') return 'bar-value';
    return undefined;
  }),
};
```

### HTTP client (module mock)

```typescript
jest.mock('axios');
const mockedAxios = axios as jest.Mocked<typeof axios>;
// mockedAxios.post.mockResolvedValue({ data: /* ... */ });
```

### Error simulation

```typescript
// 5xx with response
Object.assign(new Error('Server error'), { response: { status: 503 } });
// 4xx
Object.assign(new Error('Bad request'), { response: { status: 400 } });
```

## Test Structure

- Top-level `describe` = class name
- Nested `describe` = method name
- Each `it` = one scenario (happy path, edge case, error)
- Always include `it('should be defined', ...)` for the service

## Assertions

- `expect(result).toEqual(expected)` for objects
- `expect(mock).toHaveBeenCalledWith(...)` for call verification
- `expect(service.method()).rejects.toThrow(/regex/)` for async errors
