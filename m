Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544737;
	b=ENjvHnKMsJy9rfjKdAgf1NLew5Ku5vtTl+T23KXROjQ/yjr6NQ0yKD5YhuTvziku7940
	 uslvrWhOv3LJIqpvS/iJWenSxOqBDu1WzU6QSBwQYz6p7qOuB7sFqofHqSXgNwsZu5CXi
	 P8vCJkKn7c+NH/r9L0UCZLxVCxSWeOMSkAldwbgt/epxsyMTrQhSgnppil7ZsHjVaFZPR
	 B00f02+KtujmiQxOXiTgEsG2nkswVEEWEAeijXX5D2IEoM1ClrTE7UxX0tc1GHwaSOrXE
	 Ig6V7y/NcFBswnJ5MC7zYo9tNY49fx0Rz2/7TBzDBSmjrtWE9PAQThkisJgRXo6XiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TsIYizFmjIrpB7QoYyhqfl4qcCGaSmjph/iPX1ciZ4Q=;
	b=sse4DaS2gIm0f1X5559p6VVDtLrF3fQ0L2Z/cmSdIqRx7mYv8MQ/usLvRAveXbCkEmMF
	 trHeVz3ccepaZ8Ds1k14iNs0jxm/1duy/1+yPpKQBHYrzperEbJd8bITTpunJqGEtO+oV
	 bXM5T2XFjsd1MzDclK5xGwMnaK9BIywhHpuLo7VTFLIKKUeZC9HmUARInKV3/zljXFLiw
	 NGn4jJIVHfsp6LalfWt/oErWU74ilU0bbl/1NwQw/i97rkkQUsuEXz86am5E3l8jjHgZq
	 zQgPEglQZlFmk3OzoUxbicktU8c3dUiY5urm6yAmT2BHkCQkyzC29cGB0AR2Zt5dv3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7da4POe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89068606A336
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 21:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7da4POe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9AB1F000D9;
	Thu, 17 Dec 2026 21:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544737;
	bh=TsIYizFmjIrpB7QoYyhqfl4qcCGaSmjph/iPX1ciZ4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L7da4POeAnPNTJ8iszm4Nd0lx5d+jpdFTNh8scI9y57nsdeB50oKud/ra8/mGxehj
	 XlMab1s4RJVPyFLV2mkRtApXgGVsSItAr4aVwqqDaqmzchzm7m/axqJ3I3RIu3MyFB
	 h9TjiaF/Fl+ZL2XiK1viG07BAV4CDFFHrGY55mE0pQ3LcOaE/SQfSL5fFusOYxlAkW
	 shMYixxSyobih+9bM1lHsRihpuffTUPEeYTVegXRZ1aeGDeK+xuJa+czHOzDSRDo2O
	 2RtzL6MRwjTr2v73ZOXcWPkI+xuZF1VVu1CrV+OKNPrJVhc7BIPGov/doaHvGLe/lO
	 9NGiCVWRIi9ow==
Message-ID: <sashiko-outbox-276301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] Work around 52-bit limitation in CRI media
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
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
Date: Thu, 17 Dec 2026 21:58:56 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("drm/xe: Work around media 52-bit limitation on CRI"): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("PCI/P2PDMA: Reject bus addresses beyond the client D..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215837.8923=
5-5-stuart.summers@intel.com
