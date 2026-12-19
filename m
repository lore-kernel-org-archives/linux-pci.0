Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689262;
	b=c7avy7I8KH2LPqsV7p6ljwaXJQhC8u1jcfuZuQCkUlSI/iuyOPlf75u0VY4Ut6ufNi/N
	 GUwt5/hYTYbXtf3jjt85dflClVt9nZhEAJMKsHnVwSz3qRs1RCU5FODBG4wFkYowqFEUj
	 JUoWmH7VODtdguTorxljvJjRNGEuUo4+criBRzu/JcC4VZqIyJigmD11Y06V2ciNPLc6y
	 cjtf5IF8a37FNSPiPbXryyGKriXQoKY6uZizNtZDhpuOdhGvmVYyuKEbDRtlWIcTTo6R5
	 SseD9fDTJQqXZFObczp+idl3BBCTKsHxg6K6G6pzJv59YkjKI6tDR0cbDqS7wnBa8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689262;
	h=DMARC-Filter:Received:DKIM-Signature:From:Message-ID:Subject:To:Cc:
	 Date:MIME-Version:Content-Type:X-MBO-RS-ID:X-MBO-RS-META;
	bh=W4Bk/zdnxZMgtoxOiGienLVKW7FJbobpHiOXRMufP1c=;
	b=R74ch49jnCvmmcXT1XbyXsVavS9fq2Lyo5Jw+HHzR/4X16SVDGSwwNk7qdi/NVoBW1i+
	 qJ2XJ2qORBYun1gM2vyCzumOAb1xUIGM12IMpcoqIi3AgxY8yx0Zs6jn2OWNcY+w5MORQ
	 /3TyXBP9ARCsBXODWbALXWtnwzwoncLwI7++dct/nvPsMfXEPgN2XS0bzwdOoAe49B2Ph
	 QLP6BcjT4lLaha2rskN0T9x5f+rKf1qvnvILCo7eCKyHKWI8E+qCSw8L8Zk6UBgo4DiRO
	 Z2sqNmmkELX0MWpsA85zGc3h9OvcsO3U90w3aFkRi4l0WKkOoDLx1gXH6xNzlfEO7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YlB7NLW8;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D093606A32F;
	Sat, 19 Dec 2026 14:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D093606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=YlB7NLW8
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4js5vG6Q9NzMlhc;
	Sat, 19 Dec 2026 15:07:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797689258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=W4Bk/zdnxZMgtoxOiGienLVKW7FJbobpHiOXRMufP1c=;
	b=YlB7NLW8DFIOLA5mVZ9gpZR8grTc3fQlZpDeALmzwT+/lcr95BAm6XuBi86rz53+2RjfCe
	SJ86Dub4JpNbmvwsjIRQhUelY2pNQCil3pU6pDzTz1y5ZvOayQWupHpehl7sp02L8/Mr7o
	zXQY9apKD1/Qbj+FP0F33LOCecqcKKbaXCmGlgzn524flIEhGsJpBv/8sJdI3mWnWXjiU2
	dnbWTJGYaV0T1erw90lMY3LmGzIE9cMx29Edcf3SegAIGBMy+NoB/lC6qa62m6mgFvWUE4
	0luCLOjcIHz3E3+E81rdd4Rv/yz9kiWn+N7nR7Qj+PFdx/R8iG8Caw5RIA2iBg==
From: "Occam" <occam@mailbox.org>
Message-ID: <db829221-b918-4186-9600-d4198c637891@mailbox.org>
Subject: =?us-ascii?Q?Re:_[PATCH_v4]_thunderbolt:_Call_SXFP()_on_Apple_s?=
	=?us-ascii?Q?ystems_with_Alpine_Ridge_when_suspending?=
To: <fbeltranmillalen@gmail.com>
Cc: <mika.westerberg@linux.intel.com>, <andreas.noever@gmail.com>, 
	<westeri@kernel.org>, <YehezkelShB@gmail.com>, 
	<linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<helgaas@kernel.org>, <bhelgaas@google.com>, 
	<linux-pci@vger.kernel.org>, <lukas@wunner.de>, 
	<d@rrell.co>
Date: Sat, 19 Dec 2026 14:07:36 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="f34df5f6-4192-4b2c-ba63-9545c784cfcd"
X-MBO-RS-ID: bd6e9103c2c0087415c
X-MBO-RS-META: 7ecx91ec84ribq43bjoomsdiwwf5ny5q

--f34df5f6-4192-4b2c-ba63-9545c784cfcd
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Francisco,

Thanks for SXFP v4. I tested a port to Fedora 45's
7.3.9-300.fc45.x86_64 on a MacBookPro14,3. The Fedora port
uses its Apple platform header, retains the older NHI ops API,
and omits the newer add_links callback. It keeps the v4
pre_suspend_noirq ordering and the CS_20 update before SXFP(0).

Both Alpine Ridge domains were affected. In the Fedora control,
two external xHCI controllers reached the 65,535 ms timeout and
disappeared. With the port, both controllers stayed available.
The ACPI wake marker to PM: suspend exit fell from 101.652 s to
2.361 s, and dpm_resume_noirq from 100.342 s to 1.027 s.
These are kernel source timestamps. Both PEG links reached
0xc74=0x1e3 after resume.

Across the runs, I verified USB data transfer at all four USB-C
ports. On the paired run, I read 16 MiB at SuperSpeed from the
same device before and after suspend, with an identical checksum
and no disconnect in between.

The left controller still logged USBSTS 0x401, Reinit, and
remained functional. The relative save-state ordering varied.
In the paired trace, the right NHI began SXFP(0) about 312 us
before the right xHCI's PCI save callback. The saved header was
still valid. This demonstrates that the callbacks can overlap;
it leaves the save-state race open.

Thanks for the fix and for describing the ordering issue.

--f34df5f6-4192-4b2c-ba63-9545c784cfcd
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQS7Iq0kiPIWsgkyLJJeVVR0Hme20gUCayaPqAAKCRBeVVR0Hme2
0v5RAP9I5tEl57jnHnC1XkekJlGcBYOHtXoZQVCbYtq7HojfAQEApdpqTFEJcCMc
bOfFvKdHmV/Clct/xi/BKZXfXPBKhAQ=
=DQhB
-----END PGP SIGNATURE-----

--f34df5f6-4192-4b2c-ba63-9545c784cfcd--
