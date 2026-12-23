Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038921;
	b=r7GZu2DSqLq3CWQk2VHenKg0c2OMhK8CU9Km/6KhSToGyecywANSSXuF6GtShGAqHKGt
	 mZ/Lv0gZoTestvqITMyJZSaRR0Y/5gMdv7nUiC+aylbSIi5WUdjelg4kt4KY/iAKuVNNq
	 +eafa9Eo1TevEYxSLVqzLvEfAue2NUnTrFEMhMamA9uvA06pyL1LWssVV4cyrMz17vJW3
	 tawAPtZhp6mf0eEMxhJdAFqTKtQ3SUV8k1dZlGxkdla2jn4BX8bnF95MJ6PkOVk/3Sm01
	 Vz5gxTT79RMa68316et0RkkRxvdZ8hb9nOdUwQPSbXGgbKc3kNMkFf7hEbIiPzn0IsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C2jneklU3RNfk/Q49KtSEdFwMjMizCBZiy2EsvnYB7Q=;
	b=Y2exwmZXyJNYyglLJMsZTmlMQQ5Hlx/wLojo1+sXNCJv316liEvqXU+zu88m9OFDV5VZ
	 HVGe39pm1LQ4VCcTmm3IwihQwA6GP6vgrNHHfS1GQmyLWUQ84l9cXu8muNXBP8uT2pocU
	 RM1TOynEYFobBcoqtlPZsAcTs7PQe/OZK7fqo5bjfIHK157uI8t4/D/z0VLtQ+XiBIeUV
	 j+eHDNToxNgFEnosm0yvHTgoQP79Q3ioZJRP8lPBWb0WVPa+5t32JrWC9D3GE2zvfn9dQ
	 UK+nr4r/wU0e9ZQK1KQJN3UP7psLvYmtdAXQ/kDuRmEalmgIULEkril4E2OxZ8hO7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jeu+VIB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750A8606A338
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 15:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeu+VIB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB311F000DA;
	Wed, 23 Dec 2026 15:15:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038921;
	bh=C2jneklU3RNfk/Q49KtSEdFwMjMizCBZiy2EsvnYB7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jeu+VIB/LURN5Ih3yBz6KEd9H9wc75Z6WZkMO+44RvTZHUYJK7b6OxGxI1lWkLHDx
	 QEjXL5cFYA7pnY6MeW7b+OTS1bCWVFqGLWgT+OnYHddP+WN8KsA+jEol9R7ahjXuho
	 c8wl7BINZlNfJVnCG19dFFgpb1bsSyUQ1E9sr4941iSDbderFy7Cq5HxjsPqV/r3ve
	 waJ62XAj2eWKNwUNyNf/SXnk5TKoztxcm9yWSFRu9o7xLSMSjnyagWhb1aSSF4mmzk
	 mgUn+eFrBkSmGlM7hD7sFl0hWLCsHvb76kzFNpKzzf/uTXhLi8gyIqZVmaSW23jAPH
	 g5ik2sr2R7h8A==
Message-ID: <sashiko-outbox-286333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] PCI: pciehp: Handle a populated slot whose power
 control reads off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernand Sieber" <sieberf@amazon.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261223150337.65562-1-sieberf@amazon.com>
References: <20261223150337.65562-1-sieberf@amazon.com>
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
Date: Wed, 23 Dec 2026 15:15:20 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("PCI: pciehp: Return -ENODEV if Power Controller Cont..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223150337.6556=
2-1-sieberf@amazon.com
