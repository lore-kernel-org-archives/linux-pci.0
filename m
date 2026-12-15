Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324473;
	b=Wi322cihmu/1bdWra8x8K6HqWLmHItC2ZYkTPFKfWeL+U/cmQw7r3Qe3woZnkNAh5wSP
	 gHEQIevH7tlEH1MiYAXzyNhFzj9RkgbjhXziTnWuNvwfVSJsEvHtFfc+CRLhVKFGMoUl2
	 8pq40B2ai8HwrWUK3vlzqTT2ewssLu1f/duMJsEAUYCDVMjw26LzfV5tIyO/kuey2a8Xu
	 YcsyxwtLMCoP/L4Mc/8dZlFMnEHWaHe8N5sAw8x3HaIKiPlFqz68SMK/wcDUOLPSdQDd0
	 GYy2uJ/x1LB9IqDL6JKHksDb0rqAPEFp6PiGLUODqv001SHPPj9tlgknej8kiIjDywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1WIQpCuoN/KaLQ+ff9x5YFiKDH9u1GgfMXMioA9tps=;
	b=IPoRmvY0VyLS8b38pvvImAtHeeR1Ymx5GZkY1gFr6zXkQNifP/AqBUA+UTFXuLHRbWry
	 e7a0xvdAm98QvQt/r6EoqGJyBmefZiLIff0+1sPDQxn7tp6TwDh+CrL+fB7IK6OfzMQr2
	 3X0pBSNGxedLpVm80Y8Az8CV3qiufIDcgmf3XCUB7DV1Oax382GqlNL2ElgFbmj59kevZ
	 kRniAS36PphK8bgxzNNQ+r51BgVGkIErqR72ejI9ojJJ1c0+683MhXdnuKbzoK7H3ADgB
	 VABq5NkK5ETuV7R1/w6M+MEUikagEk5gsQZf00fkCssFARf1pyodTLJDuPCcBxTsj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/XzFccE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01E8606A327
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 08:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/XzFccE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2C11F0156D;
	Tue, 15 Dec 2026 08:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324473;
	bh=g1WIQpCuoN/KaLQ+ff9x5YFiKDH9u1GgfMXMioA9tps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/XzFccEZUa0Lgd63LyAwJzwt8fysLoV84Nefb/wKqhcf4onDz5FrNt4TOXgnpQIP
	 u7Lm9DvC7J2VH5L28BT9++N1iuJ7eyLDLemKnk9hCRW7Xa8CUdtxuimsPUl4R7QFKv
	 JhGcLWXhs+3rYn49MFxdDVmzrI4BQZowfSbgh/NXew18BMmroJzerpnobc5seEGmHg
	 jkQdCr/jq5xfsLTnr5E4FG0Hu8d9m6MfUrVJL6cA8K2T3U7lQc876YrH1dyf/N8DyK
	 H4+1uZFg+75QRSLE4Mkf82nymCSX3l0FciXUT6viKmwOD+H7H+XgE8UC7NOQZixBAD
	 Nev4i1T6sVODA==
Message-ID: <sashiko-outbox-270238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] Rework M.2 Bluetooth instantiation using the
 auxiliary bus
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 08:47:53 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("Bluetooth: hci_qca: Add auxiliary driver for PCIe M...."): 4
  potential issues (1 High, 3 Medium)
- Patch 2 ("Bluetooth: btnxpuart: Add auxiliary driver for PCIe..."): 1
  potential issue (1 Medium)
- Patch 3 ("power: sequencing: pcie-m2: Create auxiliary device..."): 3
  potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pci-m2-bt-=
rework-v3-0-f4b4640f886c@oss.qualcomm.com
