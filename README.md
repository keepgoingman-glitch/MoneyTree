# 우리가족 용돈기입장 💰
> 저축현황 + 주식/자산 수익률 추적 | Supabase + Vercel

---

## 🚀 배포 순서 (15분 완성)

### STEP 1 — Supabase 설정

1. [supabase.com](https://supabase.com) → **New Project** 생성
2. 프로젝트 생성 후 **SQL Editor** 열기
3. `schema.sql` 파일 내용을 전체 복사 → SQL Editor에 붙여넣기 → **Run**
4. **Project Settings → API** 에서 두 값 복사:
   - `Project URL` (예: https://xxxx.supabase.co)
   - `anon public` key

### STEP 2 — Vercel 배포

#### 방법 A: GitHub 연동 (권장)
```bash
# 1. 이 폴더를 GitHub에 올리기
git init
git add .
git commit -m "init"
git remote add origin https://github.com/YOUR_ID/moneytree.git
git push -u origin main

# 2. vercel.com → New Project → GitHub 저장소 연결
# 3. Deploy 클릭 (자동 배포)
```

#### 방법 B: Vercel CLI
```bash
npm i -g vercel
vercel --prod
```

### STEP 3 — 앱 첫 실행 시 설정

배포된 URL로 접속하면 **설정 화면**이 나타납니다:
- Supabase URL 입력
- Supabase Anon Key 입력
- **저장** → 바로 사용 시작!

---

## 📱 사용법

| 탭 | 기능 |
|---|---|
| 🐷 저축 현황 | 가족 5인 용돈/저축 입력 및 관리 |
| 📈 자산 현황 | 주식·ETF 매입가/현재가 수익률 추적 |

---

## 🔒 보안 참고

- 현재 설정은 anon key로 누구나 접근 가능 (가족 내부 앱 기준)
- 외부 공개가 걱정된다면 Supabase Auth 또는 Vercel Password Protection 추가 권장

---

## 🛠 기술 스택

- **Frontend**: Vanilla HTML/CSS/JS (Chart.js, SheetJS)
- **Database**: Supabase (PostgreSQL)
- **Hosting**: Vercel (Static)
- **CDN**: Supabase JS v2, Chart.js 4, xlsx 0.18
