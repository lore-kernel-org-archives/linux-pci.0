Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183881;
	b=WEuwVvgbCoQfdveXt8/53m+WeVS2smP8RbSUmbF7QN/C0tXa5sMnEYZJilJmwL1mwwSx
	 P1QwCGJkc9g34uVxgg9XLPRz3IIRfCch6JnUq7xEVk1xOJTmLSUrx9lANN+gNdRqJQUXy
	 UqlkEDs+34yeKUb2oseoNfZcPT8eOaEIZo3oBDa4YgMhsb/g71OApr9iDXXYKxazeY1tV
	 mXbZbbxDaDYb8y3j4OivsdOxA+OSaWewO7hqZRpv13sReot7h1qNkhpG57Grh5Zjkufz5
	 /TXcvtE0d+AkA+DYAmWng1vtqe6EYUIDfY+rsD1i/OzeXOn0f+2NOxsYw3eFsHB2+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fG3XoQmaoSqLJEk37qsRKFcT3fL6wusFIKUD3zqwYRI=;
	b=NUa1SGKynpkVx1i/jBtt0SzEJOmSOLMeu2dLVVbydu2RT74gKB04IBDCM3h06awoZO5C
	 S9TGP64rmnojEqw9hTCKECAih25htMkLtZ3NOrnNx5crcI5xRYkK9/2IMQ1ZGE6xPrYvy
	 oVOzknyVXLQNJeXmwnBFw3sS+MJIznHHIQFABHKAc2NOdWmnMpgOZ6AS6GQaMPGXxwu5Z
	 Vy7wz1xiFPPqVlzMZMTDkfyfcxguJHzdPYxseELDfbBKOpziDxMOwTeTw4cHfOVEKgez8
	 OLIXAiNKHbkPM3Vsj3LTl97017UoOyhA9NCKpwb+91gOq3Det2kq7tPp55L4eKTnVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6T8KCxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F326B606A321
	for <linux-pci@vger.kernel.org>; Fri, 25 Dec 2026 07:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6T8KCxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3171F000DC;
	Fri, 25 Dec 2026 07:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183880;
	bh=fG3XoQmaoSqLJEk37qsRKFcT3fL6wusFIKUD3zqwYRI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Y6T8KCxmksG2iyaVWoIJhgzk2dEuPOgS+xLV7C65UXCrQsUQLlzCushLxOocKKLaj
	 zqz19+zooiXQiUOsKO7o0Ajoa+xqKumQxB1SfHo+W3a5fFnat+P4+8l1IvzHHlv6/1
	 Rx7yvKvfwcWnjIA+lrJEdjWtT/8OIgWSZb6GGCkVTj3y3UvkqRx1YRQtjanQSoOY9E
	 RPU3waIfB+6aZi8rNoFiYgCa8uFzicjbI0E6kTS35/2sdOCZgWWtuiZo0l+xoC3E3K
	 RWXrDqg9v694shEpUDzl+eX86ISZCwlQGKChbxQd+9qf3SgsrvZbqau9tPidkzElur
	 vj2rfDYFHzH0w==
Message-ID: <sashiko-outbox-287993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] PCI: Enable 10-Bit Tag support for PCIe
 Endpoints and VFs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpaC1DaGllbihDQykgQ2hpZW4=?= <cchihchien@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
References: <20261224073101.757570-1-cchihchien@google.com>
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
Date: Fri, 25 Dec 2026 07:31:20 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 2, 3, 7, and 8: no issues found.
- Patch 1 ("PCI: Use cached devcap in more places"): 1 potential issue
  (1 Low)
- Patch 4 ("PCI: Add helpers for PCIe Tag capabilities and enabl..."): 5
  potential issues (2 Medium, 3 Low)
- Patch 5 ("PCI/P2PDMA: Check PCIe Tag compatibility"): 4 potential
  issues (1 High, 3 Medium)
- Patch 6 ("PCI: Enable 10-Bit Tag support for PCIe Endpoints"): 4
  potential issues (3 Medium, 1 Low)
- Patch 9 ("PCI: pciehp: Clear 10-Bit Tag Requester Enable on re..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 4-6,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073101.7575=
70-1-cchihchien@google.com
