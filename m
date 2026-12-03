Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796309709;
	b=wWiEEUmI/5nHKJMl7arQ6T6P5KGBH2sHGZL4uSgnsi5kT/4ySMiz43Sf44M+llPGuepf
	 Reyp4MUDN9zb+V2FRLzmr6QoMi0Ef/54OYTysKcGTaDvx0jBlhp7EhGHI5ET4ac1Doag8
	 tPMnAbu7GnvaGRV3UOA8p+iZ/pOmGqVvz8raQLexXkdr1abDraHR23NwYJruS97Q/IuwU
	 PJb2YwOw1oXaSCwcCtZvqiAx3DqRoM7o8TCt65cvwxL/XFeiKPr//q4MPlmxuE9TxQP5Z
	 gO2sBmRaCeDPb7leHKTL4yfj9CYFDJ9bmcBBz+eVvmgxhVpsjdOcecEY19qhs+TgnIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
	b=wz2P5+KHjPPctBNKCsG0RO5/0g1b8glSUT2jlQC6pDHxX0p8p5AzyLAew0tFtez/kUKW
	 3pI1pHBW/Nq6WktUJO6kl8Zb4BqBEQl05myX81sq2+csRTAOLAKSNXjvw/UxaWJCfKIF0
	 PCdZzoaGdedKphxyylGqFXSR0v1pC9PcnNkktLO5yHRl4GtBQGI+8JaDmAvHYpIB55mrt
	 7L8v9+/HnjJvHExpxg0/6E9VoJ9dxMqdL+L7Z6UtNZGmlGwPtP0hvfocVqjcOkbU8+pa0
	 BAVBSw2Jgb0bjdD/kWXwsxKVa2VWUcibv4krK5UttQBLn0EOKRbTE4BxmVnVvL4h7TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7F1606A322
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 14:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxhwCQQK
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5840672c88.0
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 06:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309707; cv=none;
        d=google.com; s=arc-20260327;
        b=i/K+6GX/Gi4R6R7s1DxickWR4s2cEtvNIZLTe0byVUIysY8BnfC+JCdM/ZvHk21aFP
         FcMRRW1MTNhEh0dRPjsj6b7wX1aQ6JV7TnNrnSlaoY8eZB9Fs44GRtvZTBIvopDs7SBA
         TxJK0n9HoSsNihXn6+wzrlWoj72MtDr7VaauHZAkqTirhpUQO3hv5Ew4qi4jwZaLcuSO
         THWgcrTNyDjR4gyKk1qNTsVSYYjkwyamgOrmkXotxqFpMRHbGVzmtIj9LdwXA9RnL9Fc
         lIw0c/PBgVjprGZkdlbQe3igrqcfkPAyH+0fCokLwWLSEslgD/EDNat0ZLyxqGX8fPLv
         7XUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        fh=ANv0jPPqnkTMR+4pg2blcxLPMXawWiPxpOOS2gwIRqA=;
        b=QXKgrKhOpwXP6zMbxMFinJ7zHTImgucaLLH6bhE+O+SfOA0fbjSd8p4KeMp2TmPuv1
         dVRxZYtg1z53cigIH2dyFmEW57kKgm2zNnr6rljSbxdF25JSyaxpFY1yCvZdeY9xCnD9
         lHrTbY8JEc3shufQWFJ6oDowI7viTfJY546NbvJ+kkRCxGR+yxd8fJV8/5G/NsnuSzP0
         zq95bs79uly8utSUlEMOzrJ6fOGRIQJQKaKlB7cj8Ytl3mVHXUPk3lxxHC605PA5LLpA
         RJKPq/neJZmfX8eh271P5W4+wI7qhaSGxsRcvJahTMwHxCH8Vdbt2I4PSdOsfzHRpZr6
         14Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309707; x=1796914507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=gxhwCQQKOn3rImOG9opqi2jLD/cszFlD/kkYjAmDyyPGQb1Vt2ykg4kN4CWZPvdHTC
         39f4LtrQ3FfFHpjDX94HMAd5X3s+PbuGrQAX4HmjbGd70Y/nPR7MAq9O2nXsUpNCmxDr
         FJVWV8ZxlZb7pzqKWbfO4yjbtmAw3jMSUsF1r+xgfYc7Y4GjwHAEKPrwcL7kgz+MP6ZO
         fzoW0xdyj8N+Wg870BhTs02vDiX6UZsn4wZ3Eh7PNprwo78yQPKnDQyyEGNRGXRU1xgR
         yU9UGeA8u4ZFMTTu4oI9evUnh/Ak8V5bwzWo/UmlawV0wfD1bD3tmtxwzzmKCoBJ68l0
         b/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309707; x=1796914507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=sM9+QUeDSAZGT4M1CKlhqTOmK+PpZ7zwvtaUDb2EM1EosTKZjWChVLuPBNjGlLRf+9
         q5x7wMPIMqdbcb+1XBHp0onGFGOywnMVZpUr2VIiZ9ZM6OoR3nm0bOlIm44mwW2kYteP
         gsh55Hn2hljr8sW9yyCFVJZKwo9XHw3gON439kdBGyfjRJmjfzI4lc/lu+C6Okj9exW6
         NC2877eTH0H2vCYfzzcfD4v0w24nJ1iG1sd/gk6FNqQyqN8LyznemMJHEIJeSu/RF6rV
         w1cO+lL8xcC3d0jKh81sIil0CA+yfXrFMz765Iv4hYCBOAQXoQXX+yYrjFN0XkV5+NeV
         qwfg==
X-Forwarded-Encrypted: i=1; AL+hErEkFptSysdVyYVK7rfxkxutUDBXWug1yNpq23VMF5JS5OZ2f2UjZd1X9pe9fxtZHR00U9yUcn9pM+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MEyNrA6/8t03CGru7T/2K1t4QGpjkesFuMdqIsuZgmTlVFmzl
	Ssh6WAPm1OiPkK69KtPggbiUVsqkBVCP8xJQj1wXrMKbnTmIHZTc1KwTIKpCgq4cGiwkc2nfTeW
	4pJytyX1KMX/34z7gVQpSIH8DuDr2XaQamg==
X-Gm-Gg: AZFdTZcdmO1hHq+rjLUiat4R8K936GbYZmhkrnmF6IwdCKeuVB7x9zGC5Epnpu+mEns
	goSKxOnOopxkQv5QYn5Oo429r2sCQzmWbVGtzdLdCqzRqIsbHVjKl6lTKmWmgs2tmaHGFGp9YfU
	WOkHHtYkh2cquaIqzTVmUXA+1mYkeAe8M/wqwMGzocY5bxhRLP2uXUkgva4YUIAp270Zb0Lh6a9
	Frsqrj13AZyX6Qwjy/5BBYEBMG1B/irm6b5uzmdOgqSKjqcmsXdxF9jasgBtU5y388wcmSG9t0u
	CQqNVEjUKqra7RI+K/IMPl5jC4Mbkb9Bj/g/nyJgH9ZxEAvAzQ/IAFptFozWB5qNYS+evFS6U7L
	ZYB1ASyKq0MMevZqWFhWrJNC+U/2LB5u4+g==
X-Received: by 2002:a05:701b:42c4:20b0:1ac:9ecb:acee with SMTP id
 a92af1059eb24-1b55feaa3femr40883815c88.39.1796309707112; Thu, 03 Dec 2026
 06:55:07 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:54:51 +0100
X-Gm-Features: Aa3M54oKbBSDqWxpyjG57z-JrSyYfgAvx0rXIqHLKMO1wzL5P6yZxfy8plr7FIs
Message-ID: <CAMhs-H-nt1tGZPqmPLvWzJoEjxkwc8Yz8Y9aPJ5QoDFg0wu+PQ@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:51=E2=80=AFPM Yige Jiang <yigejiang86@gmail.com> w=
rote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
>
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Changes in v2:
> - Drop the change to the device tree parsing error path, as requested
>   by Sergio Paracuellos.
>
> v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.co=
m/
> Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFa=
R50eqS_UxAkw@mail.gmail.com/
>
>  drivers/pci/controller/pcie-mt7621.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Sergio Paracuellos <sergio.paracuellos@gmail.com>

Thanks,
    Sergio Paracuellos
