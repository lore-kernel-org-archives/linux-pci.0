Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882924;
	b=CKKvrfFGQVFM5txE5EttCjrgqbL3+f91iqi5F+c8flV01lLw3rAMN+JLk6KVrgmB9U39
	 mh1Es/qPC4HjvswPmHLppxrnpbVXl+dAr9AhSn+oS7e6in3p0+AkBXhfk4DhYax5knfOI
	 kCX3sXz2NcAENtyRsa9Y+iwMYreZP6RSEwLtw5mu1iZKlMT4S5s+OaYAWzd6IcLM5CXwZ
	 ilRn94iuNypIL1C+PODIgivFZzDloM55atKJ5xnmPPu7gOLpDH0F3Lau6AF5aQcvCPgp/
	 i20vVoOjQ/U4X5ASIQNRm16D9A0M696DV6vrtrrlttkXORaH3qL42qbbcCvdZufMmIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GPRh+MNjiCvxZbk2eCsu8BXfefUN/jFNDuM1laVWN2U=;
	b=xdV4SaUW1afzXJhnxowOSYShn3NTQFP5eyCu3aMXl4JWqndNv5kEb4IZrSGaN37+FI+h
	 N/jawR3I4h14mWEineP3vqLtfcb5uqdxKJqywkHD5q8lifvGtFdPleVJSliheMZGr22+O
	 5tKNvtrAAbZP0J8LCoBSK9JXudXT+7xNLzi2rg4vLbGvmQKKXMTaWfwtCMT4WHsFT7TlN
	 nuT7GxgDJnNXRbCkYo3QDZW9OcmAZhisZ+tuYpnqkL1k2qEVp3ol0CAxvl8PnrdnjynPP
	 HFigCzfN0s5CKLmH9Kuk9YFhYOeqAa7K21V6LpD3To7dKqn/U41Y8dlTZYxZbv+trfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBnLQ1B8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2448E606A31A
	for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 19:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBnLQ1B8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F641F000D9;
	Mon, 21 Dec 2026 19:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882923;
	bh=GPRh+MNjiCvxZbk2eCsu8BXfefUN/jFNDuM1laVWN2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBnLQ1B89NCS005KCmIbKC8EKPTqVTOm5TnKz7gNm+mtGcwx88uGxLchL9UhqvfjU
	 MBccJqbBOf4qADiQ4XdkCSJae6Hhjj9N3hMb4o1t19QltvFNVkLGzxRZKHHdwjeg+k
	 EmskuFcqtMJLNZTdDa3kabWAo6BY03YI3KTNVcVKNaa1nCZpqScs07edYIS/LIzk/i
	 C+qi5Ugf8DUD8p41Lg/e8Xeasc5Lo5KQF4ztBireSJDAB2eBg7Xu28FWv8WREYZXCk
	 QqhrpZ26qS9Ix+XP9Xy7u9B1DLwiiLRNm4sVN2iRs120vTchOTch4GBnWQ7M3EPffn
	 KJjcSmZVGzmKg==
Message-ID: <sashiko-outbox-283077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] PCI/MSI: Skip MSI/MSI-X programming while
 the channel is offline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261221171316.1184659-1099-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1099-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:55:23 +0000

> From: Vidya Sagar <vidyas@nvidia.com>
>=20
> [ Upstream commit 2e2f69fc8ae2b280e1c5e01d876c17bc06dbe23f ]
>=20
> The MSI-X Table lives in device MMIO space behind a BAR and the MSI Mask
> register in Configuration Space, so neither is reachable while the Link is
> down. While a Downstream Port has the Link contained by DPC it completes
> these accesses with Unsupported Request, and reads return all ones.
>=20
> If the upstream Root Port implements the RP Extensions for DPC, it
> additionally reports that UR completion as an RP PIO error and triggers a
> second containment event, this time at the Root Port, which contains every
> device below it. So a contained Link on one Downstream Port turns into a
> far wider outage that takes down unrelated devices.
>=20
> [ ... ]
>=20
> Signed-off-by: Vidya Sagar <vidyas@nvidia.com>
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> Link: https://patch.msgid.link/20260909164908.2562818-1-vidyas@nvidia.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1099-sashal@kernel.org?part=3D1
