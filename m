Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762320;
	b=S67opc2rglmW7KSsIstS4zpMG4XOnVcMoqqFsvROKDbL/1wZBJaiil56mejtgFHFAyN8
	 vkC6YmKan2QfyGKi4MyjtAsQp9+hHsH6miCMgOPtajIxle1qW94YSctZm/MoLrmcQnoFX
	 Z3E2Hef3h/u7lFy3siJ6+FQV8e/ZTuSKL5d7+jaVw4v6GSKBCT9GjPgzFfNXpUVAX8idR
	 1iBNAwpHuZp+WrY2it5PZspxsb2TDuNc0MD6pc/AIIh94/Fs7FLGWGCJ49YMFZPhvwnIP
	 h4z2KMUfJPOGg+rZByCEWl7d5Qts0xscel1C6nOOeiNhIlorWYQZ43vvPBFiXtI83pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fF3RjqFrMCKtxjeJcAX1OhjMj314WJxIb2Bz3UrKUig=;
	b=ttsm7cMODSpozUdWH9Ctb0BiDYszWdVno1cSzwCvnKdTdb0F9R2Yht6lnezJMCuLCb6k
	 ZjPwbeTScDs5824tlXPPsITX+osTZkoKhEfVfZ3OvQM8Pm2QmLEoHgSrF1ShXG9F9wgpf
	 EIfVXxVeq3Qjiafkszh5wGxB8kxbnFiGPppafRAymms9CptF78bqgmostJqlrEI6jbybc
	 hXjY5MWbqs2/pa6BX1eVps2qDZ04Fnjl/PY2QZrgL+bLJVIvhEUhfEhaOskxq7UzttwFI
	 cq+im5Twso6x5JkpvCMdbQIBb5FsGepC7hBwppdsLLHRU+SpVjTCcKlSBDyZ5j3ueoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4zr4L0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792F8606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 20:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4zr4L0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4A91F00A10;
	Tue,  8 Dec 2026 20:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762320;
	bh=fF3RjqFrMCKtxjeJcAX1OhjMj314WJxIb2Bz3UrKUig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4zr4L0PkFtPF1ZdwUVTQLuSQWMmpYylbiSt1hor4SprxUOX52ljjOMVmLhmdv4/T
	 ngSkEJRKR2Cwn6nSsnHdRXk8HyKLOgGaf8cwn4OIUNWDOBtYHV2BCFh1usZIR3eCVe
	 a/fdw09cBJwKchMgsgbC2JtcjLq1PWqqMqyYekMN17fhue2m0zNTRfyj0asS9lIyjR
	 1qR9sY0jaKOvnlVdBYUCRKAWW7IBRMBrvHKPjDzgrLByM9AYLsdRoxVe1aVN3V7l0O
	 FfBx3TY1Q83JQX8Cfuev7nrfGh+VM3VTr6bCxUTCcz9JgTelT4eRksE0tPLOs/biak
	 /C2YURpdSXqEg==
Message-ID: <sashiko-outbox-257431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] PCI: rzg3s-host: Fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
References: <20261208201605.4099948-1-claudiu.beznea@kernel.org>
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
Date: Tue, 08 Dec 2026 20:38:35 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 2-4 and 6: no issues found.
- Patch 1 ("PCI: rzg3s-host: Track the controller suspend state"): 1
  potential issue (1 Low)
- Patch 5 ("PCI: rzg3s-host: Initialize the IRQ domains after th..."): 1
  potential issue (1 Medium)
- Patch 7 ("PCI: rzg3s-host: Fix NVMe resume errors after s2idle"): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 5, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201605.4099=
948-1-claudiu.beznea@kernel.org
