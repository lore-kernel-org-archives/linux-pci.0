Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558973;
	b=aoEMYRAjoyEl6krH/qs6eRwv3HvEA3B8UrEUhoRSdJ70A1GERbryP8AKxoTSv3w7E5Qn
	 DU1/zaLKvS1FL05sdvYUvpGaWZFRrriNnvsGMQvhfA4gLxI+Z9f6pNu19Zs1xuoXKGUSU
	 sck2hGkrhQfzua3/EaJe+tPKDR5I6FXgMfor9MIm7EkY05gOVFyIT+Y88zSNfaMPqmEts
	 9ospeCGUQfXMmSAsUJr7wxanH6QLGFJ981WQ9Hma/+6fyhoxvUPtsK83sWD5aSZBDYqyV
	 mTcxfudysqeqKqQF4M1YPkn4UiM4JL64r7kakGZLiA2y+ZKZO/UuEw1Il14OdCsw6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0jFjlGHdGDX35gAEUBMfmJ4xjEWJESEWq3COKWhKKc=;
	b=TnwMSC3RIpVIauLpb4s7gZG/NRNawAlM1oWJmAYp1fAzl5QDhZqM18IGUNYNbCBZ2Tha
	 i1F+v4uIGpePYOsvVRLdGUXCWiyuEIXQ8u3r4Sg2bMeQl+sJ5GWpTdKMjNC37pCD/16NR
	 V14MVaGCvtvuuBiUD+V50lKZ37wXyDt0TG7yCy8/BS/gFU7i9SAfqWqSMETD38WabaFXL
	 iepXYKRV0Kr6iNZy1a/e8LSbVUPm+XbZxNY/ytEQPCOiWtsRD8zX74ss77OJqHXeza/eU
	 mbd9suaUx1YQS/IfdQ02tB5pQl+DrEpgW9zEuScNCztOLtTKYI5VWwftoH4bIvUPwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jagPOD/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8F3606A338
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 01:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jagPOD/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F111F008B5;
	Fri, 18 Dec 2026 01:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558973;
	bh=A0jFjlGHdGDX35gAEUBMfmJ4xjEWJESEWq3COKWhKKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jagPOD/v0Ds8wgHWegFU298B7AZFgGbBP6sQ/iXQqPiI3oCLQYrwIS7+s21nXwF80
	 3mC8zoGmawtTwK33PG7CapTh4pwD0gKDB3qAFrBhjXHxTVMyewgV4jI7KH4pws0CMp
	 /YJqwPf0RAwa5Iw6Ri2cfgKFfCuvdDwgSNpfmWYt1xudEE87QUYFxOdGO6t7qJQ7Rr
	 8+J4ymtvu6ULySw6Pz6p9OAPbgRg/q/duSOC1QioT7mlxWdX2AziK3eHjFqRzB4Npb
	 AfhGl8e+alcNmsBQPiZcB7mzVrLtVa+QrH0fx7PGLGKfnsLD0+QAQVZuynjuPRnk8c
	 g3djLmwZLQDkQ==
Message-ID: <sashiko-outbox-276535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/PTM: Fix context update write buffer size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Zhang" <18255117159@163.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218015102.3331856-1-18255117159@163.com>
References: <20261218015102.3331856-1-18255117159@163.com>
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
Date: Fri, 18 Dec 2026 01:56:12 +0000

> context_update_write() uses a 7-byte buffer to read the PTM context
> update mode.  Writing "manual\n" via "echo manual > context_update" is
> 7 bytes including the newline, so count >=3D sizeof(buf) (7 >=3D 7) rejec=
ts
> it.  The "auto" mode ("auto\n", 5 bytes) is accepted, and the read path
> prints "manual\n", so manual mode is inconsistent.
>=20
> Increase the buffer to 8 bytes so the 7-byte "manual\n" input fits with
> room for the terminating NUL written by buf[count] =3D '\0'.
>=20
> Fixes: 132833405e61 ("PCI: Add debugfs support for exposing PTM context")
> Co-developed-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Yunlong Li <lyl_131215@163.com>
> Signed-off-by: Hans Zhang <18255117159@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218015102.3331=
856-1-18255117159@163.com?part=3D1
