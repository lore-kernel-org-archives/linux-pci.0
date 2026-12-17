Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519592;
	b=p/MivzL+tWH4WnM7qkXNwTdy8CdNZoEnXZ5aKsL65dGZOUlPD4d4vNqxegN5FMUxalIO
	 ef0LuE00iBT4ZrV7t8pf50/Apjryq7/g1ubMFlYh28ZNX2kYmjrUi11rIIg+5h9XGV4gG
	 HMg07CmlOWJ0sHrHettTM38psHonrrDPMtK7E4MdD0fpOHZA+8aCdk1TMsNX3XWp39f1L
	 ZFE4SUbZ/QrJHvlZNNLx7bK5ncUXU/ioads/7QKHQWZWNEZB/QZeWsD48v0qqON7nte4R
	 QHMnBxHKYDWuDiHkwp6JFcRowqzWR2l5akImQIe3UJxOQTDOrr7GSutg9cXP72RC8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=Edho/fNNNfTrhXNobaXphjfWayTGOw/5ZMtPntEdz2Z7YM28gxffP/wx6nQeLowFrbDq
	 W24c2qMfUNOx8wbacGSKMJPtWFq2+bL2a2Nk1CgPUrW+KD3+YtyAWekyvNrRxSBrqR0D/
	 b1c19odZrcnqrdB5nONDSdAwkWg+OEel51Uzl8NMR0s5ybVbjHJB1OvTgZXiT/ATG04Km
	 VidG85q+r1A7qo57ddBttfByHHi5nhA90YdQa7RUy8AHxDPd1fSeZAuDfYK9kzvrthN3O
	 xc7wer4HbC4XwlKcafSw2+CPDyWDIOB1OdR4U7vbOX8Wp/ZPABcjvA7aTYZ+nme7MtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7683606A331
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 14:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7683606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=htDdlsNg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Vd9n2ern
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797519590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
	b=htDdlsNga8RuJIsH4bJ29SoZU4nosuhAZSFIGjs9g8A8upbh/jjrKunQAHU8XA1QhQZWY1
	yDIRHCwyhX7Ct2hewv8pR2qY/rJZn9gY8iPRxUijQe0jIXOzlTfcL3B2VpL4icHazx/vH6
	VUeVN83P48R61obkVba1tyhodvQok/8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-S6bH-YnTM4eP-rxqwSbXtA-1; Thu, 17 Dec 2026 14:59:48 +0000
X-MC-Unique: S6bH-YnTM4eP-rxqwSbXtA-1
X-Mimecast-MFC-AGG-ID: S6bH-YnTM4eP-rxqwSbXtA_1797519587
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso7766785e9.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 06:59:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797519587; x=1798124387; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=Vd9n2ernASK/I4zQMxYNWC4R800jP+9tRnVkgsYTYUnGbOKLfx0Udiuc/QHFy9oWAe
         p9WI1SfxpprF5Xnv2l5uU5v6mcBPhHPpvIxs03ZFllhGuVd/iiF0VIsPA+9e2SpWt/Qp
         r53EYXcYkkLFvH7D/SaVbRmOlk+V9Qq7TXJmCYET3fUxPSh2N0X43jCWz40hyj6r9Xb7
         HRRm+dZ2m7lX7IhVM3CNs7fMidmJ3e5+LdQUSdNkZxfr6bhTDxZjtRKRVJzmjg/Btn3D
         gcFfENrIAlM65wX2q/A7cnpoxo8AoEHaMknK+CrDl/QYS2wqSJgaOWcRCLXavbyd7j8i
         RtQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519587; x=1798124387;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+MqWiPcH8XUj2+ww1wg5WEmPk9RB4Sphh7JzIJvdmg=;
        b=IsX0pNlw08bVDN8S56NryWj2UpKwWVZvPsXcW6HAcDMpWCWaa6Y/a2SULHjdyX1KkH
         HRh9Ky3d20wlm/24chFUYtXg3kMwrqxTU8BRcqsrZ6Zd9s5kSxpEhPxQyBp53HluIFNO
         JV0yVl4lu7CAaxTd8yAgdYLGMsiTuraGPfsSzBWRyToszPMTlFoCx8OK1lBjosjXnUoI
         9uF7poZ4eOGaOd49XOhb3rMjNWikuoG9IQZw6DMJLPlAgoReNYsap6omSvm0yl/7J6Hw
         zHR5EzwLyzrK/Rez3u14sFU/VTmZPjwcRSVuIJU4/3NfYLmSske4rXRc49I6kgTPy56I
         AN+g==
X-Forwarded-Encrypted: i=1; AL+hErHYgQv+NXYH7hR0mrjhkHTrHoTK+w+GdYi0+6OPeLiHvR6SIKGzEbp7Ir5e+wIA4dxQTQAQjePhjeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEO/3mF0b6OP1V+UC45Q3zLU+hEzuiNNZ2ljZGzGv2bMixcBJ+
	FruD5CnnFXBB/q3h5pzn85y3l99CEjWZ5d9d8r0wVyry0VPD1tiGg5uyvRP45wWcnpy94xgohsA
	28AfTKWUn5/IZpbjPyk32+FMXTrbCBlLrT+O04OrjUjWbz/tD1tmYHOLFyUdXDRb7hFmptw==
X-Gm-Gg: AZFdTZcxlIAZ1CeD5xMyv8F/UimzNSpb57E0tgPnUskKgYB2CazYmR8+fRaIy5EC405
	D70W8JEf8peSY7y8ENwnbGgpIxKC9IaEmcy4skweHAR3UzZ2bWXH1hoMtKd6qxiHOrJb9gpf69d
	ouyRutKn8exkBZ+2MeYIgE2H/D1014DqcRb6gK5Da+t/6zjwNu1eWlnQwfHjXxVlF0hfF9fcULg
	PzCv7BlWfL76GVC8+IqJb1Ovlo62sjySYkybxBbzAAjndp2jFb+/hbiIs8zT+2nYuRlkNLBh4lt
	EoUkrcbbS71LB4B9GHZDBo3QtKcr9nCIBUEGFSLFNBi03cr4zBlGgl7mBNEzGo+W664XK+T4SxY
	NYbQENs6BSeZhMS+9s+xx04akSydR/y2fOTFVupx/khLHts/f7tLWeujrAA86k2M4ITeMXL2zur
	azdrQWT4ixDFp6UA==
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582255e9.28.1797519586672;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr29582035e9.28.1797519586265;
        Thu, 17 Dec 2026 06:59:46 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm14587258f8f.36.2026.12.17.06.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:59:45 -0800 (PST)
Date: Thu, 17 Dec 2026 15:59:43 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-rt-users@vger.kernel.org,
	LKML <linux-kernel@vger.kernel.org>
Cc: Tommaso Cucinotta <tommaso.cucinotta@santannapisa.it>,
	Paolo Valente <paolo.valente@unimore.it>,
	Andrea Righi <arighi@nvidia.com>, Phil Auld <pauld@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>
Subject: [ANNOUNCE] Power Management and Scheduling in the Linux Kernel IX
 edition (OSPM-summit 2027) - save the date
Message-ID: <ayP434R9t1GiSUGS@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Power Management and Scheduling in the Linux Kernel (OSPM-summit) IX
edition - save the date

May 3-5, 2027 - UNIMORE, Modena (Italy)

.:: SAVE THE DATE

OSPM is coming back to Italy!

Please note that this is a "save the date" announcement only. The call
for topics and registrations will open in early 2027. More details will
follow. Stay tuned!

.:: FOCUS

The IX edition of the Power Management and Scheduling in the Linux
Kernel (OSPM) summit aims at fostering discussions on power management
and (real-time) scheduling techniques. The summit will be held at the
University of Modena and Reggio Emilia (UNIMORE), in Modena (Italy), on
May 3-5, 2027.

We welcome anybody interested in having discussions on the broad scope
of scheduler techniques for reducing energy consumption while meeting
performance and latency requirements, real-time systems, real-time and
non-real-time scheduling, tooling, debugging and tracing.

Feel free to take a look at the reports from last year's edition:

https://lwn.net/Articles/1078697/

.:: FORMAT

The summit is organized to cover three days of discussions and talks.

The list of topics of interest includes (but it is not limited to):

- Power management techniques
- Scheduling techniques (real-time and non-real-time)
- Energy consumption and CPU capacity aware scheduling
- Real-time virtualization
- Mobile/Server power management real-world use cases (successes and
  failures)
- Power management and scheduling tooling (configuration, integration,
  testing, etc.)
- Tracing
- Recap/lightning talks

Presentations (50 min) can cover recently developed technologies,
ongoing work and new ideas. Please understand that this workshop is not
intended for presenting sales and marketing pitches.

.:: SUBMIT A TOPIC/PRESENTATION

Important dates and instructions on how to submit topics will be
announced with the call for topics in early 2027.

.:: ATTENDING

Registration to the event is mandatory and is scheduled to open in early
2027. As in previous editions, we aim to keep attendance free of charge.
However, a small registration fee might be necessary to help cover the
costs of organizing the event. Further details will be provided when
registrations open.

.:: VENUE

OSPM27 is hosted by the University of Modena and Reggio Emilia (UNIMORE)
in Modena, Italy. We appreciate UNIMORE's generous support in providing
the venue. Further details about the venue and logistics will be
provided in subsequent announcements.

The summit is organized by and for the open-source community, and
everyone is welcome to take part in an open, collaborative environment.

.:: ORGANIZERS

Juri Lelli (Red Hat)
Tommaso Cucinotta (SSSA)
Paolo Valente (UNIMORE)
Andrea Righi (NVIDIA)
Phil Auld (Red Hat)
