import { CodeAnalysisService } from './CodeAnalysisService'
import { CodeGenerationService } from './CodeGenerationService'

/**
 * 统一代码生成引擎
 */
export class UnifiedCodeGenerationEngine {
  private readonly analysisService: CodeAnalysisService
  private readonly generationService: CodeGenerationService

  constructor() {
    this.analysisService = new CodeAnalysisService()
    this.generationService = new CodeGenerationService()
  }

  /**
   * 获取分析服务实例（供环境适配器访问）
   */
  getAnalysisService(): CodeAnalysisService {
    return this.analysisService
  }

  /**
   * 获取生成服务实例（供环境适配器访问）
   */
  getGenerationService(): CodeGenerationService {
    return this.generationService
  }
}
