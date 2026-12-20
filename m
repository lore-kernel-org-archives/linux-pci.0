Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789398;
	b=u9UKs1bifxaq7FH4QHcLOZrkqgBTxZBsO1JxWqjk568BCRSZ/4c7Ak2EzEb4rpHlxZTd
	 2KRwWSa2UzWdLtr00Cro5zjsiVUea8ItQ+qCAsNNKlHB2xDYEArAzzsGiTY4eewSePadj
	 hom4vy5uOG2vJfxDo3tICMJaeonSsa2FkozTW5SpLxdvu0L49gaTGZGwxPrxb0AqpiTJI
	 rK8wUuTQrX/jIGLDKU6ItR2unAsluhB8dfi12MX3fo2P8SCld1tyTLloCiNS2994OSHz+
	 zD9ScA+kp5hhBnoK0VboH3GV4HSEckTHiOZeyY17r1BS57fLoPy1UADvjonQwWe0kpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fhA7Q8dkWbAxLQ2GSTbA+Rrb91uHpoYjGI25w7TC7jA=;
	b=QfRJ4Ppmdjm99BfkldYRR2VL0DYQs7tIzZPnRdLvYwUN0lfod1dhNjBtdxuI1WzbIoSd
	 eHmQ4akM9weG2K3Avbs3CObQfWOkAO558UunowJyYl2fiEu9o5Iw342jdPVRqVvqFeFPv
	 c74wbfb8Dgc9/Tx7SVMRqb5mtxkyje+LNJfGk1xjxmmgYPh2EDQP9YDFAQruG0SKqu7qR
	 8V9vREU8VFOYhscUMlK2lFczz+1D9e3fi4HSBBsW4UAuisNbOjA6KSLt6XVwlLq06Pc3e
	 YehBnt881fVlAbKY4RijImoVJB8GitKSPnvQbxkfyxhZlsPOdXTYQkYxqLAOf5e5xVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwbW7R9E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4F0606A31A
	for <linux-pci@vger.kernel.org>; Sun, 20 Dec 2026 17:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwbW7R9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517641F000D9;
	Sun, 20 Dec 2026 17:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789398;
	bh=fhA7Q8dkWbAxLQ2GSTbA+Rrb91uHpoYjGI25w7TC7jA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NwbW7R9EBkhEtGjEN3naimx1eGEkDA5/WvB0rusORnATQM05ZX6pb9azE3yndR2l6
	 l0NNfHXgttcibFzUJctfa3iScTsp+2nW1/7hUqsnlooyvXYIO1H4GgWzww1SY6c8pA
	 28+odHQ/1WRKrqZc1po34hrb5bHYQc5TFNtElm02mBOfdzd4kEMbuD7mNNn0KypgjW
	 rttAi5sv2za9jWJmyO0++CFGg9U/Hi158mkJ7+RtCVKOMyKBxl0HLucMAEYJs72pxX
	 fR+Ndn43/ErZNik08pVT4JxxnDqkLZjjtfIb9sZnVhiXNwqNwlTRa1gIVHYfOUFiq1
	 eJW4uG+sMEoqg==
Message-ID: <sashiko-outbox-280576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rust: pci: restore the adapter's remove callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261220174130.1567383-1-dakr@kernel.org>
References: <20261220174130.1567383-1-dakr@kernel.org>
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
Date: Sun, 20 Dec 2026 17:56:37 +0000

> Removing pci::Driver::unbind() also accidentally removed the code added
> by commit 5120ea00f3f7 ("rust: pci: drop driver data before remove
> returns").
>=20
> Restore the adapter's remove callback to obtain and drop the driver's
> device private data early.
>=20
> Fixes: 9e6b9ff01bf6 ("rust: pci: remove the unbind() callback")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220174130.1567=
383-1-dakr@kernel.org?part=3D1
