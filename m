Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578039;
	b=ykTTb7nbuLbRbWxVFzmI9Kv4v/YJ04IRlJpWHWdwTRkwv99q9CqDnu9K8/1b2wt1Ed8v
	 KfjsaHerB4HdtHf7scQByzOtEgyEiwSWjo13/rSectAM/X2cwcYcLpYHizWe5ZD0Ro1pO
	 UVjUeFIozlF93E2BariHefcOye5iv+npUdmVsVUGS/hn3efvrRTKTWPlk2xuzOfJ9bF/U
	 XbCA8KUDf5fxTp+eDmPIkkaC3WTfaRRLCz7NjHB/HHKHQpdyR9MRO9Wpp+65I+VVpGf3A
	 i8KffJBarFbgVHyWilCLNTDPa8JURCKKjRL0i0JaVB6nG8vVlbtPqf3cCbGqGg7SY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:Thread-Index:Content-Language:
	 Disposition-Notification-To;
	bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
	b=tbiFWzoBmBD7LjWuqobr2lfwpCfbwUuhA54nE+2+cb6oSziIgu9W5SNtk1GIzSp1S6Y+
	 JJ+tQVtx8sXPshF6A3OztBcsiIpQaEISaNMsJPBJJ7EcUFxF5gAcD/kPArTD3/3gWYmGp
	 5BTILWqD2IsS+/E4jF6TrDk8UYskYPzgDHVuDkUIIqASUhCFaNuS3X7wjbHONohtjP3x4
	 cgrhAIkOT09zaak28aqxSsuh5Kl6Wm8pUeW6Ugxv0jpmfySV7d2wOb8iybJKYF+khgECJ
	 PTZ2enWgDP9zjr57EgkWsQ/M6OkNbF82HFuxMNfj+CtdnD+RjONQedJTsg0JPWbijNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eQ3z1/Zs";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DE0606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 07:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DE0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQ3z1/Zs
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b098d8ce5so105097485a.3
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578038; x=1798182838; darn=vger.kernel.org;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=eQ3z1/Zs5r+wsZZXPeT+kvSSFgOEvm3YRf+Q+4PJwwd9Xt4XuakzO33YbxzguZbbHz
         /Wf9AampomT3dBxNei69GSqiWlXyf+Nm/Z4NIPmRvgi/9CcsrT1rN0bWNfVxXroChsfM
         XpoNdF5RE91umlIzanSx+sytIDlGbc6/tMuHs9sYOg05JvQ0KblkLEIkP2BOcuvHtBrU
         vVhWIeR/SvIAbJUEKtTwbxetxZa35DyOpsZy/Heka3ex57Y1P+tqdtITFrSm1pS3xXjP
         KhOd6jhgwS66Z+1b14bxfs6wfi+FzNzIoh0MbuJdOv/gyTpZ6bVCe+ug4Gzzs0JesYLT
         koCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578038; x=1798182838;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtdgR17naKrDLBMYVptd6gpuJVvd1MPCAwTTYtZTkMo=;
        b=OeRIU9KY8g99SBmWQtqQ0x2jv+RDLBMO02uNv+IMYWw3CAtDxZLnEcJwhODmAk5inb
         zTlnWx0dEtiCmPwallJi/Uygumm4x1gfWz1U/7hhiytc3Yddux9X+TuAICAWva8bHY6R
         bFrZAUHp34xuAhyFUDlRwk8KUyVrr4Cslnc4tmouFh476n1xhQpEr4eE/SD7qfOBYHxm
         OwNzm44KmAWhc3php1AiCuPssCEgehC4HZP41hON9ZHXejXUL5fzfmMPriDYQfCFpxCa
         T0eCVCXkdVf2GeHv0JIqkVWw9AsVLBrMfHTTizig7xBvgibVqB6ZqreK0L4F8XBWXPkp
         Hk2w==
X-Forwarded-Encrypted: i=1; AL+hErGPxPsqrwdyfY+PDRwr9J3hm/C/H3oNe84iQQL3DnYb+b4PlRrHV/XjtjKjvL6SsFNF7XP4qrZtjcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEITSelvS9SX0oo1B8FS25ojSnFcShWxhnpZuZzYJGsGYOO/RQU
	SgCp8WNPml2h1TYeZ/NECb/e3BM1fQ3CGqNAKNMLFbeAJkuTQ8u5JEis
X-Gm-Gg: AZFdTZdW3IDtNf2hG8vSoz8VfhyrsV2IAk0XOx/UdyNOOTqeP3GGHjtloWt/ii0/jqq
	g/6CBkdoIA2vYDeet7WXyEt/dIci6jE0um9eU0KOQM3IV6rlnQ0qz2uQlBtAPn66/F3IEDMF6d3
	bvTGxEoTgILZODR+rY6ClYvUbGm7VPs/8/5IE3ALIoeKikej9QQ0JU9PHSbFynr6fwQ163rrgDW
	KFNemc9qsdvDxBCtyUF/q+vj/bR2OcOmTNHsHWYU03a0tGZSmUDF6N8DdTGqQK/xZmxwm/w2wxF
	llxqjfdgeFc4MNuZv2M0zc+TuZNrCC0tNWsz/MtNVsjXoUXtBmJzXnhu7l+iAZQNkNgjk7HznpD
	A657iM3fgL8V5f2egAUWQoJT0nt4H61WJBaWwBN3VopPmi6rQV7/Txt3PN+36+PIgj8xJe3H2p4
	1dHIdmgfoU1oQ/I3suc9Yar+luRJPgRXKrDB4PQB9108JsfRcWS2joE3bYVKbdkJcN6+HBBJpwh
	N1wbTDR/dnCwZQwGgaUJbJv/pPVunOLI1dOdOzCZsuIYZukY0tFHKsdq8BtfWnvk9g6ia7wqUyX
	3d0kgUDm2ksD3XwF41vDk0uOGQXxFLAWIlPGkSzhjUCYJ7mymByCYEZzYIjpFd4iMc3ey2dG8Cx
	pekcdtJV07W+BhOlulv1wDbKKqQ==
X-Received: by 2002:a05:620a:284c:b0:94c:901c:85c3 with SMTP id af79cd13be357-94f11efeeffmr809838785a.51.1797578037579;
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
Received: from HEXAGON (pool-99-250-26-42.cpe.net.cable.rogers.com. [99.250.26.42])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f07df7asm598627685a.34.2026.12.17.23.13.56
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:13:57 -0800 (PST)
From: "Joe Curzone" <jcurzone@gmail.com>
To: <marcomsousa@gmail.com>
Cc: <Alexander.Kovacs@amd.com>,
	<Shyam-sundar.S-k@amd.com>,
	<bhelgaas@google.com>,
	<linux-pci@vger.kernel.org>,
	<linux-pm@vger.kernel.org>,
	<linux-usb@vger.kernel.org>,
	<lukas@wunner.de>,
	<mika.westerberg@linux.intel.com>,
	<rafael@kernel.org>,
	<superm1@kernel.org>,
	<westeri@kernel.org>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add causes D3cold->D0 failure and hard hang
Date: Fri, 18 Dec 2026 02:13:55 -0500
Message-ID: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: Ad2OvllOvxJJ9opgQyCOLhKbIKUjTw==
Content-Language: en-ca

Hi Marco,

I can reproduce a similar USB4 hotplug failure on Strix Halo
with a standalone Ethernet adapter. The laptop remained awake
throughout. I have not tested the s2idle hang.

Hardware and software

ASUS ProArt PX13, Ryzen AI Max+ 395
BIOS HN7306EAC.314
Debian 13.8, kernel 7.3.4+deb13-amd64
AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
Marvell 0000:03:00.0 [1d6a:04c0], atlantic

Controlled reproduction

I disconnected the USB-C end of the working adapter, leaving
Ethernet connected, and reconnected it to the same USB-C port
approximately 40 seconds later.

The same USB4 router returned with authorized=1. The PCIe root
port remained in D3cold and the Marvell endpoint was absent
from PCI sysfs.

After 15.2 seconds with no enumeration, an unprivileged process
performed a single four-byte read at offset zero of:

/sys/bus/pci/devices/0000:00:01.1/config

The read returned 22 10 0a 15.

The root port immediately reported D0. The Marvell endpoint
was first observed 0.22 seconds after the read began, with
a 200 ms polling interval. Ethernet carrier and the assigned
IPv4 address were restored within 8.3 seconds.

No PCI rescan, reset, authorization change or power management
configuration change was performed.

On an earlier occurrence, more than four minutes elapsed
between USB4 rediscovery and PCI enumeration. Running

lspci -Dnnvv -s 0000:00:01

immediately preceded the pciehp Card present and Link Up
messages. Consequently, collecting diagnostic information
with lspci may itself mask the problem.

This failure has practical consequences for unattended systems
that depend on USB4 Ethernet connectivity. A routine cable
reconnection can leave the machine without wired access.

Could you please include Strix Halo in the investigation and
consider the awake hotplug failure independently of the
suspend issue?

Is there a proposed patch to test or a specific diagnostic
trace that would help establish where the wake is lost?

Please keep me on Cc, as I am not subscribed to the lists.

Thanks,

--
JC


