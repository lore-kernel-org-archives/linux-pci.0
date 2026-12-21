Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872369;
	b=Dim2UAVjPs+RohwwOhIKzDeY8awosQ6N8YkVW+fp7Z2jfW+UZlUxzF8SEvI9U6o0woQS
	 ownuWBg5TFqU43dRXVItTOcNShM16xh7GqUedCpDUeIn97GhHZt6Jqy8P/NxIS3v3GbAM
	 4magc3yGN27BQd1v9c2XHtCjZmS8w7POvckzErsQeECRzztqoIrOxq8i2xXMnVvFfLUaF
	 klSqc8Avjx+iCs/rFf1cYV+Jg9/6NZl3ZKevnMiaGfQMUnbH2/mjqx25IgpAVcbCsqeFx
	 9zBmNFB/WUCDMzqUZPzxlxYh+mNJQLdLvDVKbUC9rTszKi0MFmJz+iXzLw5Pm0ud99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872369;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UKOaraLSBgTsH2LHIg5cHz3MFKkvDAmYnr90+zWaLg8=;
	b=Aq1V5MHn3YSBzFLXD/1Ne+Hjhny4QQqAFNEjWMJlhSFqwIe2cpSl8S80UpPJbn0BhMtK
	 lzriziMlU4S3oNCWHSsl7cuh5iQsA5I0k7s9IIrVVY092woBfAOMw9JKCr8UGSwiA8Yjh
	 rSlrZYRBoR+d/570MkpT96bEDVAaPQ2KINlXG+kPJnMW/WmEgctSogeabXRWNrNJbvKaW
	 DztlMHzT/bkkT28SN87WOXPEp0kOlb5s+268u3AFo1+MzNEdW0UYWmhJezJVc15HXFxJ6
	 u2Sfp5YMrdDKE+EkdZxSX4e/QgcUJdyF7HqqHLeP18kykVrjTo5zNJbdZHpg/4SAOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElukARTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D240606A330
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 16:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElukARTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22D61F000D9;
	Mon, 21 Dec 2026 16:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872369;
	bh=UKOaraLSBgTsH2LHIg5cHz3MFKkvDAmYnr90+zWaLg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ElukARTcM/izcrqlcLyPPPxiahY3gcEOmILSFMCPL9naGtE8GQjLy4I3cO5ea+yj+
	 2rJ+oSh8vXSS5uudYfNurk8zmpirom4uGKwOk8pja9oUBXr8idrVfKXY6YFSNYsp7I
	 YR0Phtl/9Kemq4ZlJzr/zrMcK19Qra1rzpaiJWW9xG0jDmzVdqP6NE7e7qpsjlIGJI
	 CBhpfhsKSs735RnZWV7ebdjQHccL+v4KxQnc6lfxHWv3uvlTuPy+i8V2EIrRKZ4CmQ
	 3/KIc3KyVDyyFmwVKJLVBvWUo6OXRbGUrwyWJRrzWE6bxM7xS4rSvxjTcIq4OAYz2I
	 U2FocoIWtEHqA==
Message-ID: <sashiko-outbox-281987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] arm64: dts: qcom: Add PCIe support for Nord
 GearVM platforms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mrinmay Sarkar" <mrinmay.sarkar@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 16:59:28 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("dt-bindings: PCI: qcom,pcie-sa8255p: Add optional gl..."): 1
  potential issue (1 Medium)
- Patch 3 ("arm64: dts: qcom: nord: Enable PCIe controllers for..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-nord-pcie-=
fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com
