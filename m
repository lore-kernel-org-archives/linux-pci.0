Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455967;
	b=IuLBoyBRpruGiqd2b3/4uTNdlZwhkuC/Zz4Yqs+vPBFvixO1649GlRdRbMhUc2ClVrpy
	 7B+pkt8Nw7cZAEy0DlnDowEEKKaGX3TpYz3cNB6qskhNCKFmJ/5NrjR1IVswCYzGvX3dh
	 3rJEZ0YbHqETVyWm3PZ9nMwnO/fGboFyJyf+60Uzedywl7MpYMRFEORskyn9sK8UnFryp
	 VutMSXVEZcghgC0S7ZpFzC6Cr1oJKHQkM1FARoSB5hIQXXH2ZTQIKt5jngnmeZ2IeCl+L
	 bBiZxXslLe4kMMnIr8oFfuprp7GzwCsxVLLWqVw332M7y3vwXw7hZs1NMm0FE/K4LPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5uD0ZUwhCuYnA2Ugy4btJUyOomKgGbsp4lzr03bOZZU=;
	b=h37Mxkbf3TYDjlhisHdGyGXoxhqBdc77FhWMx0UcHLQFtbfs1MeOggYMCiMEaJfu2TkL
	 CszolIEWyDKDQeoFj+X+XyN8evukcXVbNrE+LeHSTeEvmuu2AEyVVMX3MiaCuZW70gb9V
	 QX5hX++lYjZ67MPMQxu9mbvcB5pAkc9cess/Zp00vCclEOvsFnq3zvjtyYKYlesnRg94U
	 qk/lMotCigdPgiYcmyhXc7YE897Bj3FYJ5pObLizPj/GigBrb/jvaWW7K5JnlKy1JNa7J
	 KZRSxFUYthdnEL9cIIHSevsAgiPebXUhtzMowg7KZq0txmtFlClyBk7IlZmo+KNH3tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eyf+kxWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B492606A686
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 11:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eyf+kxWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0751F000D9;
	Mon, 28 Dec 2026 11:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455966;
	bh=5uD0ZUwhCuYnA2Ugy4btJUyOomKgGbsp4lzr03bOZZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eyf+kxWVS/AG8z13t0+MnfWFI6HxRt3w9J1lJgrjTFF7fS9QAkKqU7M8ZYjAEzY6g
	 grkOjRqLVK7i5XjBJPyCbPYokxr3Q5BKYGa9gm+wh9IQD7zUqCVbp9Wgkk9RL8l/TI
	 9M7zWG30XrQol41FziMM+gnTcMiUwDJ74ljrb6Bjfjbxj0u1jt7iVu5rgFGR2HbgJZ
	 FJauMi0aHRSoxRCbzPftglFKTOA1cZTUixvVMbCVSMPWKDKpZs/cF5a5gP+WBzgY/+
	 QC1ppX/AM2VpU2p7hjG4Ish8GfHioz+OX4xwAmHiih1wYbHBM/YDQNDoy1pW2SJLMc
	 lesRFSySfWbDQ==
Message-ID: <sashiko-outbox-290271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI: mediatek-gen3: Fix IRQ lock safety and enable
 wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fei Shao" <fshao@chromium.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
References: <20261228-b4-mtk-pcie-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org>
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
Date: Mon, 28 Dec 2026 11:06:06 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("PCI: mediatek-gen3: Allow MSI and INTx IRQs to wake..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-mtk-pci=
e-gen3-skip-set-wake-v1-0-d3adc44b5934@chromium.org
