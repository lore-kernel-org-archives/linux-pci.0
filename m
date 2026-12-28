Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471419;
	b=fIi3c39Pj9haslgsEDnVlzb7ugdr5ZBKPRFpdbSlDJQVKNoJvaTZjf/71c5sq+hdPq13
	 tG/2TcHnJGsZkFGkZcCrCtu4kGO/q9gkK/BT3O+HHGNWbqOMdQ6BdAbiFxNpNXIV2tWgb
	 hhlHA60l9HaerG1jYPfTCCT5rTzOB63iNUBoI1fyA8QYLv9NUQ+i8DtzXXVESlmSsYHBM
	 OeITJpFRwKM9smPFnGGHI+XtCKDBuCOBOcHBjWagwFnHjcB3qgsHveiea/RPQlaHMvZcA
	 N/bTvZXhh1EDVa/4UbUo563IITlMNzwflqtvNc1lBE2fLag9NsdUl9GcTB0x4rMKvTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c5U9d0AphUUdE7zsZJ7+YMJL91Y8t6Yv9Jvawrd6exE=;
	b=h1/S03D8A6ypwPTvSHKXXjVqHFE/3cYneDocWJcvtVxUEMSc7/JEGO/VbmkoL4W/8Y8n
	 l2MgCxkNzYIwSj08Y3qj1LxtAUgse4ie5U1RbZpWrLnxvjOgmQtLiP3f3W5ozt9/wtx+V
	 Es2BxFvCHPyMTaPUexLsCWTsqqJtLn9ywS6ojR2F9jmfbvI8tZCpSfQP2ZMgFpStxYBhd
	 jGg2E5bNUyJodLUFLu/HB7YasM4QijLtRXy61ymr4ZSCzqrA26xeZMqH+D18OdLVEjlKP
	 psPdIQ4W1pFzdIQ+pgSsnTZHkGrCKeK0wFsJQcD3aqY3C7F02iTSbjOZunYGFEx82aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjavwU6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F21606A31F
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 15:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjavwU6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFA21F000DA;
	Mon, 28 Dec 2026 15:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798471419;
	bh=c5U9d0AphUUdE7zsZJ7+YMJL91Y8t6Yv9Jvawrd6exE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LjavwU6fAF9r0Ph0D5y6szzUT1NbCklRV3+sk1LwLLYe8K/J4LyMeSwYcCvzc11/3
	 QGXbsIJ6js4LjxPQ0D/nX5TH5Y7GgzQMwfxPcTsiRiUgabS1CyR3h3Q98pYvixlVK3
	 haM5NgBBGV5dou5USGsA+U2MVnQojrDFUhxBDGzumz3Ja3eZDRYQbcY4FlZYoIbeI1
	 RIljJLhGTu5DEwUlMVoc9NHDWdhHmMPC3i2ytawhJ4IHlIkTOMG4VXdkRbj5PMl/uZ
	 GAE+MAsXAIjW1ulvn40mMu1sthceQOoXjjyDGf7p4a6lWBMZRZh+quig+UGq5EubIh
	 6TdqDRCqAZjMQ==
Message-ID: <sashiko-outbox-290578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] PCI: acpiphp: Fix acpi_scan_lock locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rafael J. Wysocki" <rafael@kernel.org>, "Linux PCI" <linux-pci@vger.kernel.org>
In-Reply-To: <2437768.ElGaqSPkdT@rafael.j.wysocki>
References: <2437768.ElGaqSPkdT@rafael.j.wysocki>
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
Date: Mon, 28 Dec 2026 15:23:38 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2437768.ElGaqSPkdT@=
rafael.j.wysocki
