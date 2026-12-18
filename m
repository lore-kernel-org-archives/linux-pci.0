Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609973;
	b=XrXO2jjREymHGg8xaguFv2XA0OS5U0zP2xhLFaJR3gKDVfyi1oxf5NUl0e4E3tyyDJLH
	 NbAOqoyL94NtsHDrdUdD8eRnSU9nd16/3ljcMim8mwASnIhpvPWDD+33jjjhYfgynYPfz
	 4xf49Md7ecEeOCYnTSCF0ybGrlVOMVMnwYdA61+95QTYQGyWQ2wNT/h1V0OEVsJPENHDb
	 THea0lFn3w1OmMeBSCV4DC1vNrgUdZ9BVzKWIhUD65rFtZUghtVaYtR5/K4W/Uh8/n2+j
	 A3QG9Ku/Wu1Itw8qhK8VCYSg6M30elQvxArS0abQBLzEXEcZ93/lJ/r+/Wr/FOY92gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ki07oT3aafFzglp3gOhq0lZaWaoR1sCKjMarg0SOFdM=;
	b=GwXtCPdHmWwnBy3W2qwpNEie15HEPTj4Fo4Y8r7pqok9s/8sNdX/jXOK6bxtdYLFGTgA
	 /CKidWlSdNp0WMDYYDTN+eFCwrKZPeAr5OOXp2hZ3/4hs4+HnpC6d3iKUn+piQ1keOb88
	 cBLRVUA4pSZSzy7ZZ/jNJmab8AWKBvTsljtl3tG3o7w/kJybfDB4c1HUvRmiPj4RGuD6H
	 9DyOB5FCpOhig+ejVymt7z+dcUD43RhV5zJD+/f+J0GBjLHPoHHGMw/YRsCzoB7hRovr6
	 kLCz9zDKvXsOtst0wQePt/7EWFDKAP01stjAez2u0eImCDXFpeN1/Vt3Uedujxe32ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NkM/FMsI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29705606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 16:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkM/FMsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92B01F000DB;
	Fri, 18 Dec 2026 16:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609972;
	bh=ki07oT3aafFzglp3gOhq0lZaWaoR1sCKjMarg0SOFdM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NkM/FMsIm5aUfB3F9mr/ZgglVj0xLC+idqJSljHFwh1DCs3JFWNBYANI0Ctv/evJi
	 uHWELgnAQURncgclMRV8KIVzhKa3dUBH9WR1Z2HQzUloyVKuj7lAfcnRauLxV8Rx4d
	 VkJ6rmeIYxbjf9PUkxLT6Lk76qoW+wvqORB1bovEwOxhlsiKIywnzaRxHbm4vFdSl4
	 lfdY2oPwSp3UrCjPR0d2+ZCa9NR4f+Jz17FYCjCdei67HQy+FPrNSaT3Qnh17ORnv5
	 wOggESsB++h/BYIniqHPuk411yQg8ixFWeM/CNZdbEAeNxvtn3zXJVbJSnr7AvlFaX
	 dDruZAKMaFeMA==
Message-ID: <sashiko-outbox-278139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] arm64: dts: qcom: Add PCIe support for Nord
 GearVM platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 16:06:12 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("arm64: dts: qcom: nord: Enable PCIe controllers for..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-pcie-=
fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com
