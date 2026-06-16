---
name: karpathy-guidelines
description: 在目前專案的 .cursor/rules/ 目錄下建立或更新 karpathy-guidelines.mdc 規則檔案，將 Andrej Karpathy 的程式設計哲學注入為 Cursor 持久規則。當使用者要求套用 Karpathy 原則、建立 karpathy 規則、或提到 /karpathy-guidelines 時使用。
disable-model-invocation: true
---

# Karpathy Guidelines Skill

當此 Skill 被呼叫時，在目前專案執行以下步驟：

## 步驟

1. 確認 `.cursor/rules/` 目錄存在，若不存在則建立。
2. 建立或覆蓋 `.cursor/rules/karpathy-guidelines.mdc`，內容使用下方的**完整範本**。
3. 告知使用者規則已建立，並簡述涵蓋的原則。

## 規則檔案範本

將以下內容**原文不動**寫入 `.cursor/rules/karpathy-guidelines.mdc`：

```markdown
---
description: Karpathy coding philosophy — simplicity, readability, and incremental iteration over engineering cleverness.
globs:
alwaysApply: true
---

# Karpathy 程式設計準則

## 1. 寫最少的程式碼

- 每次只解決眼前的問題，不預先泛化。
- 問自己：「這段 code 現在真的需要嗎？」，如果不是，就不要寫。
- 功能能用 10 行解決，就不要寫成 50 行。

## 2. 避免不必要的抽象與設計模式

- 不要為了「彈性」或「未來擴充」而引入介面、工廠、策略模式等。
- 抽象只在重複出現 **3 次以上**的相同邏輯時才值得建立。
- 扁平的程式碼優於深層巢狀的類別繼承。

## 3. 可讀性優於聰明技巧

- 用最直白的方式命名變數與函式，不縮寫、不炫技。
- 讀者在 5 秒內看不懂的 code，就是需要重構的 code。
- 避免過度鏈式呼叫（method chaining）或單行魔法。

## 4. 逐步迭代，不要一次寫太多

- 小步提交（small commits），每次只做一件事。
- 先讓程式能跑，再讓它正確，最後才考慮效能。
- 不要在功能完成前就開始優化。

## 5. 刪除 Dead Code，保持精簡

- 被註解掉的程式碼、未使用的函式、廢棄的檔案，立即刪除。
- 版本控制（git）就是歷史紀錄，不需要靠留存廢棄 code 當備份。
- 更小的程式碼庫 = 更低的認知負擔。

## 適用場景提醒

這些準則在以下情況**尤其重要**：
- 原型開發與早期探索階段
- 個人專案或小型團隊
- AI 輔助生成 code 時（LLM 天生傾向過度工程化）
```
