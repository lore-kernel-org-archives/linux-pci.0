Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458222;
	b=VLeXz7gw41AJ8pwCvYcxMjlnKs4kPWBQvVgbO9SSnvS+CwQks2hQn0tGyZ78rh9wRaXh
	 7a28xj1BwWVR/ii++XlfFcRWffpX1GE4fdMNB8Tw9IneIKAE2HPaziWnMvWAB9ynzyuzA
	 QDzjypQCvVnYHp7QXggrkbFAOvWSaRQ6ZP7GS3BjvSAPUNEysM8l/LbWkzftV0MT0drmq
	 iebKP7NprewBfzUk4TxbcAhi5ctCD1urCrd2MNwLJwVnO8QUd2CB7sKAKOyY7t3Dbh8kk
	 94/D2xw97A0XHCnVQj6ryTpxHmOPl3lmbcicOHqS2GqUR1Ag0NF171Kg8R2aJ653L2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cQl5cViZJTht50myAh2J6pNpUUWfye7Tlfjo9d2lOl8=;
	b=xc/K7kd/s3bczu/cgD9XHl6Kk7NYX3JrE2cUbcMyovzGrAHeHl+i1hcdagzwwajPWKWY
	 /JtsvGRht96clZy4+ZmrpFLcXEZ6x58Q02zaSaizhLIbll1KOMm38c4dJmGfLAuLr5e/K
	 31V5yMg7QQzfsTGn+Nb5h97TR83S/JqAo8Elt+kOYE8Kmf0fRogx8ZqgNB8SCpRyj5+t1
	 38KspQetosbUoe67JhjLXK4NCVtdDduuatAY6wNKwoCHyaP1JqgvOBej2wzX1zFwLDzno
	 0Rbf8Q4/ZOH7vg6d1PrwchE1oRptJFOeOD2cI6/JnkOh06vIb808iTGQCV8hfucEXYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQDJ8KWH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5152D606A33D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 21:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQDJ8KWH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A6CC1F01562;
	Wed, 16 Dec 2026 21:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458222;
	bh=cQl5cViZJTht50myAh2J6pNpUUWfye7Tlfjo9d2lOl8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cQDJ8KWHV00b0HW0q0lwcEXBebbaRutNwSia1gnvoLYt7HfDrnR4JpWX30vgPClyo
	 xLPBO9CCrE9cGoFShi33VXudEW5lWCgZkkGt/Ka72cX258gol0rdHbE+IsuoUm/Y5O
	 bKeMbutYgncHc1xuGt2/030kQqDcxoEAtJfwPt3oNDb0uw0ym9ThdDs0EO6/Tbst+b
	 LpPcUmsjKB3iR1FlWTZO+J6K/MnQslAKGySkR+ywCMJpJiU2WZhwjxifYE80TkFrOn
	 P3xRoQXYGr6bAJVLP3l/M51IBm6cA/PrK3PGJ9+d/nUMbFgJKUJGRaROpVok6x97se
	 LmCG2zK4I7m4Q==
Message-ID: <sashiko-outbox-274065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/20] PCI: Index saved configuration space by offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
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
Date: Wed, 16 Dec 2026 21:57:01 +0000

Sashiko has finished reviewing this 20-patch series:

- Patches 1, 3-7, 11, 12, 14-16, and 18-20: no issues found.
- Patch 2 ("PCI: Add accessors for the saved configuration space..."): 1
  potential issue (1 Low)
- Patch 8 ("PCI: Save PCI-X state in the saved config store"): 1
  potential issue (1 Medium)
- Patch 9 ("PCI/ASPM: Save LTR state in the saved config store"): 1
  potential issue (1 Low)
- Patch 10 ("PCI/ASPM: Save L1SS state in the saved config store"): 1
  potential issue (1 Low)
- Patch 13 ("PCI/TPH: Save TPH state in the saved config store"): 2
  potential issues (1 Medium, 1 Low)
- Patch 17 ("PCI/VC: Save VC state in the saved config store"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 8-10,
13, and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com
