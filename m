Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498869;
	b=yRJeVoIHU/a6v+rQzmptHwrHUwjhE20L5WGceJqLHyP1mkIyuyiITYoc51mfjd9g8gHF
	 weAjoAyQ97YZfEQUxa9E4gehL3/Q73ehUu+QUbmNm+bML3/dCnpKe+PkfXhZvimvj8m+P
	 Zk2dxT9l/topoLyFAIQyfxVRGtI/PIwYLwgUSeySI1QM+WMdvs+75iUKzUxCq4pa/kTlq
	 cwBrPkB11/uBLFaQKfcssJClYqPK5DRhl6FFgkJQWFJNECqMRdHWEiJ//1ESGwMOAvUjR
	 C+HMJrFZ9Zh9tFOaz62GeZjGRmlLaP+C8AAGv3v5oNwil0Og1L5lnzza5s318n8NwmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RHaZbQKvxGk9Eils5Oa1lyGk71mnxxnlHi5KRawpG8M=;
	b=r1stVaMuMyDBIhvTsbdqF9sRdefOjLPKmo3LJ3UgqJ840c86CbgpsIRYFNl91i2ThnCP
	 TalrLizB6L6RQiRSDmEChqFpkvFhf/ty8d730aBIbh6BTbBtQiGoyEVhXn4c9GPw6y+4t
	 +Z2z0F3YWgcNae9oQKReFLWr7u55Brjcc+dwP0qKoFcDG9xffNLIPhnaReNd2AOtAbSke
	 uTdP0pQQ7Xh9tZSj6yHjkA3fBEtHHVO4gnspj9ZY5k/gwV5V+0h66UdMBiv5fWMElzOei
	 ZN9W1W2EdNqDWAgJuA0aqJDMJkAdu6D/JbP/JXp04Fi7tKF0+TlCOqdba2xjQfAe3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5QEzy9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC5D606A683
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 23:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5QEzy9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187891F000DA;
	Mon, 28 Dec 2026 23:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498869;
	bh=RHaZbQKvxGk9Eils5Oa1lyGk71mnxxnlHi5KRawpG8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5QEzy9o7/jJi6T0pHpl/ooRmAYG01oicWuhCeTQbzfgzFYpkKqo7Bt1sGhIiIgCB
	 nolNQMjythvvjFByUyPB/Ov20xc1YYB1TPekVzK8ACacgxT+OYDicqJLJEmkVjcnJJ
	 XrVPINY01wXlom4tlEZfHRP2avmzYsUGPlVlk17t+cPPw6G+ZJQE9T7XfHpSK7/b1Q
	 ANYAdzxt1HKwXbUwOAE0jabxWFXDBtpvhBNTOnFMNz/0ouc5+2N2yAndUwfSQylRx1
	 9IESN17JjAF5bRgf7T5wtE24HWi1fFiSXoa1TVOR+yAKzYDIeyXDYB+osBgJhnQudt
	 i+XC5fkPONO1A==
Message-ID: <sashiko-outbox-290976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/7] samples: rust: add an EDU PCI driver sample
 (MMIO + IRQ + DMA)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurice Hieronymus" <mhi@mailbox.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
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
Date: Mon, 28 Dec 2026 23:01:08 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 4-6: no issues found.
- Patch 2 ("rust: pci: rework device enabling API"): 3 potential issues
  (2 Medium, 1 Low)
- Patch 3 ("rust: pci: require an enable guard for `set_master()`"): 1
  potential issue (1 Medium)
- Patch 7 ("samples: rust: add EDU PCI driver sample"): 5 potential
  issues (4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-rust-pc=
i-edu-driver-v6-0-b865661fb8b2@mailbox.org
