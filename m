Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237011;
	b=xZiZW1dbFsJ/i8mMcmld0/Fkim+wT8TXPjMl414o0nzrESuIJ1yaM9j0LDW8wA9ptnG0
	 fVCdtwtGbpOCwCgHXOaWzrdMBs8G0Pxc94iNA0dWpuWF6iTL0Xp+7C9xtmVbcio66hhRY
	 gxmmQmUngRjA1Cj6DIcGwp4Ztbpm4RQHHKwHUEAQAVqtU3n1tDAhHEflGhbqqf5+XmGYl
	 oMk2/tsumZFhauPVIauDIuwlzNfXu8DgQ92epElR770/+Mjm+qMxHHA80csRlvJATW+WL
	 3x+r7+JmvxWv8/OKVNshEmF0AA4e2GuhET/ndl8bJ/Nyhm8brWvHNGu8R7jWhCMmNTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wdqsTOPgb0n8kTWBLpTuglxrSoxoBRthpClF/JAllMA=;
	b=OOVptSd1Qa+L8KvQQRnZ3dJhfVWODc4xMoFLb+XLisTEhXeQz6R5/CvWbYdx7cz+ndm3
	 IlVY8Y0/t+6A8pTxlMx2Va7/q188RsS+e33xUg5rKIEs8ecWIThxbN/EqXjjZORogOeO0
	 k6pdEr5w53FD6Z5DDN8j+bbhZ1lfArxLdKSM+0IQOi6wOYG4DpN021u4VioFZxy/bhcsO
	 8FpYLts7SdRYhsj/tPDje9K1Yq1YwXXA2KpUe4RbCw/oTSDWf74cx8R55NvRFry8pGgVS
	 JXScchwvNHyYivmO8tnUyYL6bkjHg0+Crf9siiskXbNS9+gz9iTYw9oDcccbekU0NXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQRCKyQK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B903606A33F
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 18:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQRCKyQK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CADF31F00899;
	Wed,  2 Dec 2026 18:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237010;
	bh=wdqsTOPgb0n8kTWBLpTuglxrSoxoBRthpClF/JAllMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eQRCKyQKof6xAAOlOL4pRDqEtgZhIHjYGXv3xznChVJjs1nPx/EiXJSMxSMxf+mlW
	 OOoaDaSX7ZEZqDENa+99iOSQIp8IimsA3XaoDyrmwDo1P1JLi6BkAzauqeitl5BuIF
	 6Y6uxOet6L0rsmXQWJhpoJKQYFunYygfVSNdTvSGMr3HvpeuHQxd3pURXULPWNUQV6
	 NV4iDY4HwgnY2sSXC88rh23zPSRnUkopNZhkyIrPm4ndpKsLkfPPB5LK2yTyPMMImV
	 iJbT81oBcjDtX50gUJCgrzLgEzc4A+uAFYcKvZgAA6Wx2C0fO6f6rN74jBJS5IASZ6
	 M3KroLrV3Lrig==
Message-ID: <sashiko-outbox-246446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] samples: rust: add an EDU PCI driver sample
 (MMIO + IRQ + DMA)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maurice Hieronymus" <mhi@mailbox.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
References: <20261202-b4-rust-pci-edu-driver-v5-0-f7d23d6dbe20@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:43:30 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-b4-rust-pc=
i-edu-driver-v5-0-f7d23d6dbe20@mailbox.org
