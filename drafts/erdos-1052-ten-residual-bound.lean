import «erdos-1052-assigned-bound»
import «erdos-1052-nine-cutoff»
import «erdos-1052-seed-residual»

/-! # A certified residual component in a binary seed -/

namespace Erdos1052Ten
open Erdos1052Nine

private def smallMultiple : ℕ := 0x4d9664994a8f9f324be1231dd4f96dc8976d474492835255de199f3eb79d12f6b0d871ffe5022baebff916e1e31662a3960ec169aaaab712ec36ea46a5b0bcd5788295b827c1899f74a173401360e72749d17afebad030f4962f52b613c562806589bc7b3cae4377baef8802e2d7515db0cd28c92881b180918f1c180d1fbf67e0361538bcc6d0f6de6d6fa0188ff587a2ac693e71f5fcd4400f5e63f25c47bba83ddc0bb0582f4e42dc5518e563e992ebcd44d73568d3d307c130c3fdfbe1ff76c34183bed7ec65a7f457596a25de102335c50c1efac434fde5cb9e31769ada60b222682e0c2fbfe1c2ceafb812778c65db00ec044cbb091cd31352868f118ab3e09897491bbef1e83ea95a73bbbbb2ed92f375cc1f40f91da44a9631a1fbee20a002405feff8c1e32990aec0a1729f5a01ce00005bcf200dd09eac0377e3c6aa032f32349ad45fcf9c8c2b4f5999229c70621d7f3de514677b40d7fe84de9d94cd6dc18395facfbd77dc65fbf902435cfc8b989de732396b7b9677fbf686a56de9ce7dd8f2d7be80854c3e22315d2302b66f4aca9a112492b0d358823411bf8560837b17e5518b0df52b971f418571129dcf25810f3d788500cd6afe3c419fac276efd98215a1d24fcb38254f152d5fa2c352812d809f4fce220f6b0d783bb006fc5967a7d1918e6b537d715344974440dfeaa4c36e2209fa55f44d2c06ba76a6acba4f7441f5663d394260f6f9818954a7cbdff730a49430bd77608cbb6e95fecf4638beee30ef17adbe07dd6c2d2944e9144af7f116c143d14d6a7c0660524a427eb69d6199dd1ad6d46760d0e8e53cc5d721f49c0b27d3366a528fcf50d0f239719466ca13340958ad0994393973d09c4c41c4b85bb9173423997ae822cef85efb961c4e54b4f88eb660b0ed74b618f18586e068c6c914df35a9b6290bfd0551b696421a01e51cf1de13322aa273fb8a1499f40ca3dc2ffe81e9ee49c13e8f5f412ad460daaa91946e121e91f4b2152bc12c12215adcc1fdef4ac3fce332a5173ed69e9eea737e31ef52cc1c2814c3abd5d5c62a0eaf25c9d8146cb2251f6e41f77350dcd5399df3a87d17f5561bb5d83ffb6d58736f5dc668a6e905e520bb69d4f9bbe4de51879336fd4ee87de6927a4bb9ea48dc5656f5b73db9ab8c6d1737d78a35c940fdd019e1cf09ba00ecb842afc6cc685c229d5ba4150031eba08a0853ee8dc8c366e6c2acc1be18fbcc12085750586708e5efecf547a549da70556638ba2c025197100cdb50229429512e8212776e86df6edc4f8264406ebf5a6c86bc4d58dd01ed39f1fe04f81498416cef9cb6bff93f1fc11c67b67578d24fa7205eb1a59a103c8205eb59f76aed9fc4a96334448e692b96afff7f5c2575e5176c4b682b5b21696d0bb5a50f5d327ab29f66aad0036aa8d5d4db2cbbdee86b07e4a3c8d79170ceba9797d2db7d6e826aa8685a391b0256c856ed1306fed6a23cfb3306c075f8a2a1b68cef8d081a6bacc10367922ae77a59ba7577935a3753e6025054f598d605f12e449b2bb5b5cd53c3e4dda2f492cbc09641151be47bcc0046555cf3d48b3b201d394ef714f15406969d0653c0a1dd6cf246c1287a9e97461975bf7d0052174248f2bd243ef2e5a757d463597578f0a2dd03a0e68a9e9b43da75b45d58f075a2eaa3781e1fb6d5c0896f841759158feb15c85e5e65767c1409f030baff93565d31ea3c896f40a01636035853149070688ec1e7832cd37d8868fc98d6018bbd13e6091140d142e23019351d5fb3d14cf6320948f7003ac4e92a9d5668dc2fef6a0d3585e0371e0fb19d6e78ce321debe1031a701a01f754f8b965e204564835c15dda6fb0e26e50ce87b439e59580fe0514e0f9164011ae43c81ab53b0e52c9d06d97dbc420c6efd3c0f0df34a029cf3ef764c76a5404595708167c4c9f664746d59323eb207d656e38e9b797dc3d2ad4f281c2a297f554e3c190fb54ea516a5bbe01aca0bebaf9362f0aad9ad5724eb27054295b3bc69028a4ec4e44fa087650976ac7454e50617705270744ba29843e273c03257ffcd8035955b7e2eb9aa35544e026cf05b2c18ed1027c268558e5ce3e99abd04ce832800e40129a8b8f3887ab7e151bbcedc6743b56d906138fdbc46c92659222f06b8e07fd32ea05e57d4af462eb482bc6722bde5630f1e10f897a5d5c880cbbbddedf0b0ae95e412dded8fe3a5baef1920a3354298a0f800d7ae261363454ffbe07c27672dfc7beecd7a05e716b70a3eb97327064841b7b485bbc57f54a83bcf1b383717d84320941bff9b7a9a7247e2103b79cf617d80337667f1f8f46368ae488d76ccfa0dc76dce39cc51ee4f2ede5eb3e5a1b542dc5ea4a98cd6c9b7bec58a72852b040fd2498f69717d469d0c06ffba930e6fbe96b1819be2d985d453bc759d5095f754572d23aaee41087c0a1e8c1a7f56c0168049ed735a4260c708135fff6b58c3cfeb724ff97d03fe10480609b314072b39ce890c5a62dfa504069fac3b70e1ffa01699478717b8792000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 50000000 in
private theorem small_checked : (List.range' 1 10000).all (fun n => decide (n ∣ smallMultiple)) = true := by
  decide +kernel

structure Residue (a : ℕ) where
  val : ℕ
  seed : val ∣ 2^a+1
  rough : val.Coprime smallMultiple

def makeResidue (a v : ℕ) : Residue a :=
  if h : v ∣ 2^a+1 ∧ v.Coprime smallMultiple then ⟨v,h.1,h.2⟩ else ⟨1,one_dvd _,Nat.coprime_one_left _⟩

private theorem Residue.large_prime {a p : ℕ} (c : Residue a) (hp : p.Prime) (hd : p∣c.val) :
    10001 ≤ p := by
  by_contra! ht
  have hm : p ∈ List.range' 1 10000 := List.mem_range'_1.mpr ⟨hp.one_le,by omega⟩
  have hs : p ∣ smallMultiple := of_decide_eq_true (List.all_eq_true.mp small_checked _ hm)
  exact hp.ne_one (Nat.eq_one_of_dvd_coprimes c.rough hd hs)

def valuationGuess : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 0
  | n+1, q, x => if 1<q ∧ q∣x then valuationGuess n q (x/q)+1 else 0

def verifiedPower (A q : ℕ) : ℕ :=
  let t := valuationGuess (A.log2+1) q A
  if q^t∣A then t else 0

theorem verifiedPower_dvd (A q : ℕ) : q^verifiedPower A q ∣ A := by
  unfold verifiedPower
  dsimp only
  split
  · assumption
  · simp

def floorAt (A low q : ℕ) : ℕ := q^(max (verifiedPower A q) (Nat.clog q low))

def fromRoot (a : ℕ) (hints : Finset {p : ℕ // p.Prime}) : Residue a :=
  let F := 2^a+1
  makeResidue a (F / ∏ p ∈ hints, p.val^verifiedPower F p.val)

def mass (A B m X j K C b P U : ℕ) : Prop :=
  let k := m-K
  let D := if C+k*j < b then max X (2^(j+1)-1) else X
  K ≤ m ∧ (k = 0 → b ≤ C) ∧ B*(P*(if k=0 then 1 else X^(k-1)*D)) ≤
    A*(U*(if k=0 then 1 else (X+1)^(k-1)*(D+1)))

instance (A B m X j K C b P U : ℕ) : Decidable (mass A B m X j K C b P U) := by
  unfold mass
  infer_instance

/-- A residual modulus is used only when a prime factor is compulsory at the present node. -/
def fresh (a A : ℕ) (c : Residue a) (Q : Finset ℕ) : Bool :=
  let R := c.val.gcd A
  decide (1<R ∧ ∀ q∈Q, ¬q ∣ R)

theorem fresh_prime {a A : ℕ} {c : Residue a} {Q : Finset ℕ} (hnew : fresh a A c Q = true) :
    ∃ p, p.Prime ∧ p∣A ∧ p∣2^a+1 ∧ p∉Q ∧ 10001≤p := by
  let R := c.val.gcd A
  obtain ⟨hR,hnq⟩ : 1<R ∧ ∀q∈Q, ¬q∣R := of_decide_eq_true hnew
  let p := R.minFac
  have hp : p.Prime := Nat.minFac_prime (by omega)
  have hpR : p∣R := Nat.minFac_dvd R
  have hval := hpR.trans (Nat.gcd_dvd_left c.val A)
  exact ⟨p,hp,hpR.trans (Nat.gcd_dvd_right c.val A),hval.trans c.seed,
    fun hq => hnq p hq hpR,c.large_prime hp hval⟩

def strongOK (a : ℕ) (c : Residue a) (A B m X : ℕ) (Q : Finset ℕ) : Bool :=
  let f := floorAt A X
  let b := binaryOrderHint B
  let C := ∑ q∈Q, binaryOrderHint (q+1)
  let P := ∏ q∈Q, max X (f q)
  let U := ∏ q∈Q, (max X (f q)+1)
  let C₀ := if a%2=0 then 1 else 2
  if (binaryOrderChecked B=true ∧ ∀q∈Q, binaryOrderChecked (q+1)=true) then
    if fresh a A c Q then
      let t := max X 10001
      decide (mass A B m X ((b-(C₀+C)-1)/(m-(Q.card+1))) (Q.card+1) (C₀+C) b (t*P) ((t+1)*U))
    else decide (mass A B m X ((b-C-1)/(m-Q.card)) Q.card C b P U)
  else true

theorem strongOK_of_lower {a A B start used X : ℕ} {l : List ℕ} (c : Residue a)
    (h : Fits A B start used l) (hab : A.Coprime B) (hA : Odd A) (hB : 0<B)
    (Q : Finset ℕ) (hq : ∀q∈Q, q.Prime ∧ q∣A) (hl : ∀x∈l, X≤x) :
    strongOK a c A B l.length X Q=true := by
  unfold strongOK
  dsimp only
  split
  · rename_i checks
    let f := floorAt A X
    let v := fun q : ℕ => binaryOrderHint (q+1)
    have hF : ∀q∈Q, ∀x∈l, ∀e : ℕ, 0<e → x=q^e → f q ≤ x := by
      intro q hq' x hx e he hshape
      have hX : Fits A B X used l := {h with lower := hl}
      exact hX.powerFloor hab (hq q hq').1 hx he hshape (verifiedPower_dvd A q)
    have hV : ∀q∈Q, ∀x∈l, ∀e : ℕ, 0<e → x=q^e → (x+1).factorization 2 ≤ v q := by
      intro q hq' x hx e he hshape
      obtain ⟨pr,dv⟩ := hq q hq'
      have ht : q≠2 := fun ht => hA.not_two_dvd_nat (ht ▸ dv)
      show _ ≤ binaryOrderHint (q+1)
      rw [binaryOrderHint_eq (Nat.succ_pos q) (checks.2 q hq'), hshape]
      exact power_binary_cap (pr.odd_of_ne_two ht) _
    simp only [binaryOrderHint_eq hB checks.1]
    split
    · rename_i hnew
      let R := c.val.gcd A
      obtain ⟨hR,hnq⟩ : 1<R ∧ ∀q∈Q, ¬q∣R := of_decide_eq_true hnew
      let p := R.minFac
      have hp : p.Prime := Nat.minFac_prime (by omega)
      have hpR : p∣R := Nat.minFac_dvd R
      have hpVal := hpR.trans (Nat.gcd_dvd_left c.val A)
      have hpA := hpR.trans (Nat.gcd_dvd_right c.val A)
      have hgt := c.large_prime hp hpVal
      have hn : p∉Q := fun hpq => hnq p hpq hpR
      let ft := fun q => if q=p then 10001 else f q
      let vt := fun q => if q=p then (if a%2=0 then 1 else 2) else v q
      have hq' : ∀q∈insert p Q, q.Prime ∧ q∣A := by
        intro q hmem
        rcases Finset.mem_insert.mp hmem with rfl | hm
        · exact ⟨hp,hpA⟩
        · exact hq q hm
      have hw : ∀q∈insert p Q, ∀x∈l, ∀e : ℕ, 0<e → x=q^e → ft q ≤ x := by
        intro q hmem x hx e he hex
        rcases Finset.mem_insert.mp hmem with rfl | hm
        · simpa [ft,hex] using hgt.trans (Nat.le_self_pow he.ne' p)
        · simpa only [ft, if_neg (show q≠p from fun hh => hn (hh ▸ hm))] using hF q hm x hx e he hex
      have hv : ∀q∈insert p Q, ∀x∈l, ∀e : ℕ, 0<e → x=q^e → (x+1).factorization 2 ≤ vt q := by
        intro q hmem x hx e he hex
        rcases Finset.mem_insert.mp hmem with rfl | hm
        · simpa [vt,hex] using residual_prime_power_cap (e:=e) hp (by omega) (hpVal.trans c.seed)
        · simpa only [vt, if_neg (show q≠p from fun hh => hn (hh ▸ hm))] using hV q hm x hx e he hex
      let C₀ := if a%2=0 then 1 else 2
      let j := (B.factorization 2-(C₀+∑q∈Q,v q)-1)/(l.length-(Q.card+1))
      have hh := h.assignedBound_of_lower (j:=j) hab hA hB.ne' (insert p Q) hq' ft vt hw hv hl
      have hsum : (∑q∈Q, vt q) = ∑q∈Q, v q := Finset.sum_congr rfl (by
        intro q hq'; exact if_neg (fun he : q=p => hn (he ▸ hq')))
      have prod0 : (∏q∈Q,max X (ft q)) = ∏q∈Q,max X (f q) := Finset.prod_congr rfl (by
        intro q hq'; simp [ft,show q≠p from fun he => hn (he ▸ hq')])
      have prod1 : (∏q∈Q,(max X (ft q)+1)) = ∏q∈Q,(max X (f q)+1) := Finset.prod_congr rfl (by
        intro q hq'; simp [ft,show q≠p from fun he => hn (he ▸ hq')])
      apply decide_eq_true
      change mass A B l.length X j _ _ _ _ _
      simpa only [assignedBound, mass, Finset.card_insert_of_notMem hn, Finset.sum_insert hn,
        Finset.prod_insert hn, hsum, prod0, prod1, show ft p=10001 by simp [ft],
        show vt p=C₀ by simp [vt,C₀]] using hh
    · apply decide_eq_true
      exact h.assignedBound_of_lower hab hA hB.ne' Q hq f v hF hV hl
  · rfl

#print axioms strongOK_of_lower

end Erdos1052Ten

