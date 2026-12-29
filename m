Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509573;
	b=iSt1vqe/CfphO4VQgH7Fvy+7Q2Dc4PYGzTk/PMNGd2BzMLVDG2s3BRuhJ7aYuTBoYAN+
	 udCQF9AIGHGeteJlFkPpSHflBNLHE4lbvu70gBL+Aalq1yqHC1rzrwLQNymH/OG0mQMaA
	 0StTyJJMy4WaSkzSrYttbEPJHP1tB8mHAUIk+zDmk0+VhRYTwoJiiymhvz94oBcHA7WSZ
	 RAxD08joLgil69aBQvgOySvTjBjHW1bz94cV1HJB/i1S6PaKgC2pGt+zgfF0eAxFJeAdK
	 7jPUMrqrhN0elMraIOqUAl8xYEfnYRxtejcpMsplfyroVEdLd0p+8eIroIkiJ5LqZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JhB1p0Z7FxuJhvo75hZqOXD1Hs7RZW8f3rxR0+B22jo=;
	b=shdXsyhTbTUuA0+nYUIU/VVT/viLOSmt1snt62rBDK5YfUa2awG/feOOH96VMBeu2j5a
	 UCigKB8UcaVdUShXyJqlKPgYZvtkyPRaKw7UQZQXnSn1739EwxNSutjXqFxMIU0XXlnod
	 LS7R5B5Y01OEo9kkoFU2xJzKKTwT8BdB/wXoXShUFduYQnzFZpGpmrv6S4oDsWA+Etwh2
	 TGMVz/EDTnUasawk4k22HTdowoWOHttJMOwBfdKqhqSnrGRvCiJOltW+7fcTpQNsoKrYn
	 kn6FdX4N3/mek5MNLMXW/qBoGApU1O2MSP5eLVf9Bhecm6tAOnCL6HB8o2VV/njnxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9aCzjQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B78606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 01:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9aCzjQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 300E01F000DA;
	Tue, 29 Dec 2026 01:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798509573;
	bh=JhB1p0Z7FxuJhvo75hZqOXD1Hs7RZW8f3rxR0+B22jo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9aCzjQOO5PBhLpqT+3TZSSIxTlfS9upf780q56DLGBrvt354xh7GRCC1MfZvetHa
	 E6Jd+EwbmFUOCQew4SnXmUSw9pluhGHJKxSquzUdfu/p3T8mDLsbW3zr449MADM820
	 JGOgcdyqGkIPEqGLMoYl/SdDeShS+Oq6aFH9sw4hKb/nwy6abJCZMswjnIyaauAZ9e
	 raIfcjbihEyLgjJH0EZQlaTK46c2f/Uz1PGA7fXPcnHz41vmvRd6w9pjS0uEFU4IIp
	 cJ2L1QqNQcYBsfvfOKD4mERvwBFR8f7ozOLBAJbUXexkd/s/zYTkrTsJxn17ttldeI
	 DTTJRjbSyUYNw==
Message-ID: <sashiko-outbox-291070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PCI: Fix host bridge registration error paths and
 ACPI ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261229014932.353734-5-rathodpriyank@google.com>
References: <20261229014932.353734-5-rathodpriyank@google.com>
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
Date: Tue, 29 Dec 2026 01:59:32 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229014932.3537=
34-5-rathodpriyank@google.com
