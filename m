Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428805;
	b=RaaGXKoAFirlRLXyofrRgAvp8SWgm3OXh/3+i6vGUV3xksKJ9TuRI+8zNU6+ruOn6hkX
	 HUezjIkssmV39BZ8s3cfJfVahpB/txGXWQTGaKHnRKRTnJi/mmFBL+Cc6RzWokvVYBIot
	 wQ3rmXKCdVKQraWlpJKyNG2PsBDOwib2HPS+ejaP6TfaI3po7rkZKVNmkZLK9N1mfGnTr
	 SPYBvoWbmYjTHVadmDbpJ9jIB++d6YMbA+n4HFoM0NnQT7DtsCZwwN/uwhhk0oWtbpp8c
	 qIfxcDAuWmEF4IJmeYGQmCVZVm+Ipc6U+5x8qkKPc3v09FMlszE9XlR1oN932Lxd4rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428805;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=krwM9ZtUYBO2u6OH1sA8oHQf1CnLDItunvb7RMFFS00=;
	b=yAcn522R2QrYJIkbsNxln+DG+HKUhe4H/ZdZF0lewX0oABOrLl9lx/qQdTkHaBPHKKDd
	 gdToGlVYeKlU6ZYmcJJa9j4z3mzgAn1GK02wgWK/etd3Occ2V2ARF3ijOLoUvUq4/5es/
	 x0SrIKk6AOiK9GKTlOHXLS5iPQ5edVzBGiOVaTMksuxFD2VQaRvXz+onTrQXIYhPR8f95
	 82bKP6by2Y4AbahPhqPxJY4DLYB0kJAKtgcijuS0TCcLdY5cQKUlDqmE0gxNoi2lT2Z9w
	 ozrB0WQi07nDxjzPOiLYoGRUTsCp5P1GMcHNrTT2FnB9KRjKsfXwv6RD8tC3JPf3eEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HIoJDvrv;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2AB606A320
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 13:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HIoJDvrv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428802; x=1797688002;
	bh=krwM9ZtUYBO2u6OH1sA8oHQf1CnLDItunvb7RMFFS00=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HIoJDvrvgNgdiU46k0Ye67/rnB+NklQOQv72Bs1tGPicaKeP/kilw27YiUu2xFonk
	 Eyvh38EWrK198JCclKukWn67geiVtVGUKFA0lKCxSmedsu9GmPFuTa0Orc4HyzQFf8
	 EIdWmiXOGk/cK1moAikTjSLXysKZG+Lsd7BVvfnwiFx+QbBI7QIZ+rI0icHibK1jYo
	 B0WKp3BjMM3kdNwtd4X90D/qeWZl9mrkeFiAL7TT4S+zMmLf9PtuGtxtZLTLTTzst+
	 IYE0YtikB+Fm2skEXmlU+0NVkF9ZTT28O/Uhyi5CtxlGzty+Xfaj4NQh/R19M7T5oX
	 nWeOxZJjFXLTg==
Date: Wed, 16 Dec 2026 13:46:40 +0000
To: Marc Zyngier <maz@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>
Subject: [PATCH] PCI: apple: release MSI parent OF node after parsing ranges
Message-ID: <uFWey4yJZErleDBt5kv-VaAXGQYiYvYPGOs6YNOlyXniqE8kigmWB5qwl3N3byUXY2nuTvOjIGF99fPw4FKrwZ1hX5HpAKDK7DWLlFN2E5Y=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 288d2c2414fb44d246489adae9677838a17426f4
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

of_parse_phandle_with_args() returns an owned reference in args.np.
apple_msi_init() keeps that reference on a malformed msi-ranges
property, on later errors, and after successful initialization.

Release the node if reading the vector count fails, and after copying
the interrupt specifier into pcie->fwspec. The matching parent IRQ
domain keeps its own firmware node reference while the specifier is
used. KUnit reproductions of the short property and missing parent
domain paths each show a node reference count increase from 3 to 4
before this change and no increase afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 476c41ed4597 ("PCI: apple: Implement MSI support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/pci/controller/pcie-apple.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-apple.c b/drivers/pci/controller/p=
cie-apple.c
index bb6f1e58d68fe94c7b69ab7069c90027c77fc948..144d94e66d88d60313da2768771=
46cebe0ab342b 100644
--- a/drivers/pci/controller/pcie-apple.c
+++ b/drivers/pci/controller/pcie-apple.c
@@ -697,11 +697,14 @@ static int apple_msi_init(struct apple_pcie *pcie)
=20
 =09ret =3D of_property_read_u32_index(to_of_node(fwnode), "msi-ranges",
 =09=09=09=09=09 args.args_count + 1, &pcie->nvecs);
-=09if (ret)
+=09if (ret) {
+=09=09of_node_put(args.np);
 =09=09return ret;
+=09}
=20
 =09of_phandle_args_to_fwspec(args.np, args.args, args.args_count,
 =09=09=09=09  &pcie->fwspec);
+=09of_node_put(args.np);
=20
 =09pcie->bitmap =3D devm_bitmap_zalloc(pcie->dev, pcie->nvecs, GFP_KERNEL)=
;
 =09if (!pcie->bitmap)

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


