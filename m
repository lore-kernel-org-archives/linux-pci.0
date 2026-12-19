Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644325;
	b=qEOf+s4ABeVm5Y6jB8ZJdoO5bkMdr61bSh8S9bOv7itlPcz/6JD9g7zvX9cdkFJOrbhV
	 18Nur9swKerVooeMsl8NaYX+zYhdD0QaArMOVYBNG6u3Q71GzoovpC5qCpfk1820jm97O
	 M7oc6IIgB5HQojeX9aqMl4Irv7FwLHmvFltrrPqVOwfFJqRdvTaYwPweCxajoRgvfc/+h
	 D6fr9ndh36gqZbuLblyfjmY72084mlkl2sRAOzWYEaVoH/OfPEUaSSipwateltrm9cWys
	 wjriyRl8hnzi5FyZ9rONGXSgrsnuncuOdKEHdm5+Bi+aKtgEJ7s4p39h6XD+wRRQPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7W15cwZFp5pVqWKIHFRe6CzCB9A4AY40OLieBgtbyy0=;
	b=n+0HeKdQkZJZ5kkB/oOqkFGSujpLmntzUTnEmddx9740cbI3NndKLN10PfMJ24pntboC
	 oiNE6dHAjJcdX8hiIogqav+/E2eyHkDYGTimLCpVfHu6k+5opPFl5LvJK3BGEsHKBLZpq
	 sbafJ4ftylOhaOqqx7YGlw21otqprNiJ8zY2ahPOjO1vaR2Rc0giI1YNgGGEAH9OTFnao
	 Q/EVkjEtbaI3Ys9Iuf4J/UM5PGGi4cPz1wYG8HmUvtK9Q3qYrizTd2jt+Py13JhZ4pn+Z
	 WT2HjvEALt6fNFrcDBkClyiq44v9OIKMuPHtnWhU1v+uVn1GhImSYk5Xma7RJhFJpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0plT1g9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E23606A333
	for <linux-pci@vger.kernel.org>; Sat, 19 Dec 2026 01:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0plT1g9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762FE1F000D9;
	Sat, 19 Dec 2026 01:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797644324;
	bh=7W15cwZFp5pVqWKIHFRe6CzCB9A4AY40OLieBgtbyy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A0plT1g9raApmnwLfxbbUfCgtFHcWZLq/c3DkuUouD5MD3YAMeo5PBJ6iQg2qc+mz
	 WqvMSM5dKEH5AP8F/OqEmDsAOAIKk80Ua8WcLCWDCTiwyRJ6FqTCT1slaiXEV+cw9l
	 L2AibJeWnmNDTc+ypLgxPIzf/A5z3OyBYiREh8JTG1flwNWodJrcaM5DZ9l/y2VYot
	 WPVdeVx7eGTM9cFZMw9LIMiYVVnlIW3kHM+FPydzEf2MPaHd4V54jSWfC72lkSbIv9
	 8VvSkBbAtA4hOXn7QxT7Ta8hchs+zM83QCNK8xS7U82AkBKMHhhC7hZmtxQggVhty6
	 HmfcmMq2rZ4ag==
Message-ID: <sashiko-outbox-278895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 01:38:44 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: meson: Add system suspend/resume support"): 6 potential
  issues (2 High, 3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-b4-pci-mes=
on-suspend-v3-0-f4496cfb7be6@iav.lv
