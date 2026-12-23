Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004439;
	b=MUHAMMjp9k/pm1KN9vErJzg6O66YzxxcCGt2apgHO3A3C8pA3lsaU6o8YEBOS9pfZ7QM
	 CQoBKudA23jpWDpLjB29he4AN5XWbHMCeOW0H7BWiPP92lWRzl+JcNMwlRYj9Si39Mv+r
	 qv43NOZitq3inCwwFOzPcca8230qsMFhEtkay2RvFouf6mnvS3H+8bgRATmk0a9RS6czo
	 oYfSQqZX2uzkh4Tdx1cSSz8y08oM/31G60DK8yeL3jr6tfnazC9Tkyn9wIPrxD3M1XEf4
	 mXimLhgjjtHm8aovlmYXRdrYKyYOFBOVX8nLqkVplE9E7A+fog24OxTrNgn1cbhT4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BEnBtsz4yU/8GfbKDNsfs9ZIgL5olg5izX19IKoYhTo=;
	b=TVeohtf9Y2v3CqcHIxz9yqYHHn115cqZMknxooBx3zWBqJqGj4jfpYGLBb+8GsTJB96A
	 JKDnd+W3Fu/7TufSMGagkKK6aO97Cg4wl5P3RHl3h75udHOzGeGdxkWBnJuREHK0mWSnr
	 O3QyAxTeqJIjFQGrKhiAxd9RBU6NVbnUtNvcplufpMlMm0gs66kSYUxf82ogtKKYiUMvO
	 RxUM+hEg2laezx1xatJqUIySS9Yy9CbBb4m9+8367mUOoS8Ysr0+BP5axM/qY70o+l/n4
	 Y2Ns4cG83xx0E3WFL8VvxWghZlMp6Rixz9IH4aISRrAAtgRazqVt3VmxoGOnaJFo8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0FrVDj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AF0606A31A
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 05:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0FrVDj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB681F000D9;
	Wed, 23 Dec 2026 05:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798004438;
	bh=BEnBtsz4yU/8GfbKDNsfs9ZIgL5olg5izX19IKoYhTo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M0FrVDj6IdSmGlrCB8Y+iRGgYj5RK8h/UJ0JyT7jST0xJWyuepE0Z6AWXNTW1ZvAJ
	 jimJTwCjGDL+0ME9Rreir0xdeaOn08HznYGqWmLVvNErrQp1iPW57rN8PvXfzxNjPK
	 zOZilzbr7N030PihTnu79/rMCiGz6l3S0KGjgHC++VE1Y/cDQRWZK2FtpqF9FN5/KO
	 0ngAKqGlQnwm31UwcEORZNlMFyjXRGte8lXPmlB8IBc3yRMYNPSJ4VlgJTZ1zNkfdl
	 HO2zcVrI6KgKqTW2RzJfsMhfNpX3i8ES+2cP06mPFN/NMaZ6yE7obikdvOWk1RS0yc
	 qMSUwqiVWeXvA==
Message-ID: <sashiko-outbox-285590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] PCI: Avoid accessing unresponsive devices during
 capability search and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>, linux-pci@vger.kernel.org
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
References: <cover.1798003391.git.rathodpriyank@google.com>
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
Date: Wed, 23 Dec 2026 05:40:38 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798003391.gi=
t.rathodpriyank@google.com
