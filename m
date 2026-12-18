Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557338;
	b=jdVQUmN6fNdOKOvpwBcXchaC6zD1rhQgu7uziGPS39rN9O7cN+FOdCSicW/9YcfBIm5L
	 sWelNkXwEzBoq2lXkt3PSSnaNeZLPgmDLekhEqy3HsjovHQDT+leHm/r3awiSBgqlDh4S
	 PNDHw8Q7oJGlG9cBx8NbcjmUlDindEKe0szgJgyOh9/Cm5awZv4ikMoks7j/Gdd4gGw9A
	 lsHyJ14WBHIHN3nJWWfybnQGHZ68ZtSS1pvZ22tN8e3SiOK14cvdooRzLMB4GyGrF0uqB
	 dQ1kIubGpNiYqpV4D5gaM5hLp/hj8U0n78PLyqfM+euFq6OrR1CZT55V3uKUfTN/dnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dPZ4fwkvSCigSqsPBBiwmyR188epikesRaTMV4G768A=;
	b=G0RdBU++OjrkkhQawSsy3TlFXJsJij8lxB8NBUjh4UoiztnTnkiIOdyaPsAtHM4XoxFT
	 hK6AIcbcA3S84XD2zHkqruzaNdo0ZxLmNCqDtdXoEPOn++zxyWl8afQTq6DvVZEFhReUv
	 gc/4oEWWvqylFQltdUe/UGlheA8Ag3HYnLZQ9qrqcJ1JOoodpEiCpkfb79UdrfKsnwwO2
	 veLcInK0pUvXMtmjhjWQoK+gY4FAuWZL1TUTP3FXhTHKIUXSDqsUNiQdp4XJtmE0pJXK8
	 YkJbrAj0xvDC2hIPBK5tlJxqpUWGM4tviqVhC3X8hpiRBd1+BD46poxOTCt6a5l7nhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp+Ac4WV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73BD606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 01:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lp+Ac4WV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3A01F000D9;
	Fri, 18 Dec 2026 01:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557338;
	bh=dPZ4fwkvSCigSqsPBBiwmyR188epikesRaTMV4G768A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lp+Ac4WVeIVLs9qM9zNSjXhI/CPcGrH+r/oDBNfVKwaNTgm2PPyJKhOZym6YJ2Rn6
	 v4vgODmc55Abczip0KOdG6Z38obDxmVpNAGzoCqHGN5+CPsPB3Jc3lb1F7irsObVW+
	 GblvefcUGn6zmGKsRBE6gKw70WKNo1HenAEUKGi7uHwva7qE6uipw6N2BQ4gJr2Gjy
	 0gysCk33xC19RrhuR+jZsU8b1Y6gx+TQGBIfS2vqh5C40th3DIM0dCsUvzcbV9KYgn
	 WVXP6jYQUaEKJgo6Pl+O9z31T56hIG48tmTOLt3Zc1ys0INP572zss2zySRr76SAp8
	 4w9jvLZeXmOfA==
Message-ID: <sashiko-outbox-276519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] PCI: rockchip-host: Fix hibernation with
 endpoints in D0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
References: <20261218-b4-rockchip-pcie-hib-v3-0-07d30efb6636@iav.lv>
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
Date: Fri, 18 Dec 2026 01:28:58 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI: rockchip-host: Fix hibernation with endpoints i..."): 3
  potential issues (2 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-rockchi=
p-pcie-hib-v3-0-07d30efb6636@iav.lv
