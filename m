Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424709;
	b=me7A8bW4q5H/bNiJj1RdzkC3A9FVKVLs4b/fKYJN86gZbEgOhseB+mPSvGQr9Jh4dts2
	 Xrrw+ZF7ldMxU8fHJ+kXlM0fEhWPNId6tJ9C5MnbUPoz+7auJMTW5UE6lc/LgEkGUBuTj
	 WKW2unnP/IqvmymoY9Y94XEP9XtShdDWaQhmHSnymW/CWGur5T+WGw9bSe1Vi5TaQ6Azx
	 tRisgzrFZ+Ig6PxoN077wpIdlxVniwJqhxyvkI9ym/2wVUggRmcVpe3QFsMvG4tLHAUQE
	 B1c0g08BNPU0Wp3dgLavkD8Mxcq+nd87Wfgwuw2UcMJDE3OuPzzSuPxS4651VeNXg2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hPeL+5G8FnKEtcE1lyBHpqdLshJMr7xxBGjCJybyRsE=;
	b=whD1edTM/9jbak0ePeltgXagGX6dn3vZbAwPtcfKW2eK4sltp78AWXBxEo7twZ6eF5oL
	 3ExwSo3PWnV2s7I21swUVDQA4sasmpQjtfx9bYNZkl/ASZwL9kWwv7bfYIhzUvsC1B+sT
	 wod6sKd0RGk7qBfkfimwsHf0jTk33nfmf114FE6fsLLw4SUAd/8DDwBQ5cT+r/AWhEowq
	 Cl2mKV2HeX582qgTwKg8JzwwdxSmA/MfGzqhljoiM+1+gMgETMsWTGKzkcm9WMahSA1Tw
	 5XhAkc6Q9Oq91uiRwNzD9bUpMxXUIWeQMD8cA8PlNa14ZnkTOJlbhpliK5x7HANFHNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMDAoj9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453D8606A322
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 22:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMDAoj9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132D21F00A10;
	Fri,  4 Dec 2026 22:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424709;
	bh=hPeL+5G8FnKEtcE1lyBHpqdLshJMr7xxBGjCJybyRsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AMDAoj9nPTHLPqMzSMVFcBEo6XDgyCsNFt9JwKjkBNKV0JjpZydtkJKZvPwyQflf4
	 tju8wVZ1xunLwMPzCMYjc9yZ63IjG6kLxBAa8q9NNfMzvpHkMTBZHRBccOypXavGzH
	 x/Y03omxsSnFgowgLQs7D+iCxcNdl5HeloS9Xa5sxNXArLhCtiAVDzkwnnfEZ/LdjL
	 WaIKqQZBLdqX+y7lQEG7S8zOWgTMcCSCGSnn/TTjfo13ybXqel1ZlhqQqcob/R38k5
	 l6v3qzD6q3hbh/8GJrrjYz4NdeZBOJRNXlMvDag98GqAOfl1RjmhLNtaZrs0TLCyYF
	 OKNkqY5CHwH8w==
Message-ID: <sashiko-outbox-250785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] PCI: cortina: Add CS7542 PCIe host and PHY
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:51:48 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("dt-bindings: phy: Describe CS7542 PCIe SerDes"): 1 potential
  issue (1 Low)
- Patch 4 ("dt-bindings: PCI: Describe the CS7542 host controller"): 3
  potential issues (3 Low)
- Patch 5 ("PCI: cs7542: Add CS7542 PCIe host support"): 11 potential
  issues (2 High, 4 Medium, 5 Low)
- Patch 6: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-b4-cs7542-=
pcie-v4-0-6d0101b281b4@gmail.com
