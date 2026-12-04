Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=rqE7O6NHsxUgq4vgHk56ctJ92AKRjH9VYeMujyv2moOA5MkJDYoyDMIxYqL7SALquChB
	 R6tRxZ/0pvhkB4gYlyg0rU068dv+4MZ1OxL/K99QM5ioErEYVfcxZ5rrMPQhCzdtY7Xlh
	 NAECUXb7Pm4CBRu+ZJdxndOIwdV0F00wVBDMBMiu9xL3YrZeItfpzS9nTIJerY4SYw/QQ
	 tHLeh6qXRr4vkCpCJfwBl8IaMCNcHyl2RM2TcJSYPe1eMTKKAD28lBdzjk1puclVw/PGk
	 VZ9uhf7qMil/rhXoVLJ1PIa++p0DUdLEqOzG9FW8hBg0ipuX9sdzMVGj1rNmRiQ5vlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=jtNo4nd3RuKaQGBTEpB7z0ZpPahi46MSq8Lq5tG7vTHf/WoTdi+zZ1vkRC8Xj4jhQOpB
	 hi/71gthoTDEXPE57VYKXgrud9Jnd5JU5RB0kh4C0XtVvslRXN3DYL5OoDXB41ecfisg2
	 1lni7x8Bnl2Nz6/ZIEUdNg/xHQg/39WARvhbhANp0qyPoHw1GsedvRdTrF6m7KI9KEvAN
	 diXNmq4wLEizIgdykzayycGtFse51N7dt24uNzNEe1GxdfO/mcJcFkLpVPEqktHsKjeZS
	 2o53AwBMU2H9LFtYfNHga8chQNJIgqkTdctjEA8vlrHrCfpnYq7fEgsC4UtMjqNCAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DE9606A32F
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723213eec.0
        for <linux-pci@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=CZmYYh4V2h0wUcS7oZ9ElZgQlpseEQr3b6uAwwmYzHWxXBz5sGqySGZAbnm0nEBbQV
         5YG4sc8Y+dtGH08Mwe8xyDrafcO6e3txHwq9D9Eez7VUA01Hw1B4IlTlHLpsKPpFBmZi
         ANOBOrdh57b8sJBxIUFPRMX916UxTWecK9q2LWD4zgC8vCTq+VQ6RSuj/q/XD57sFqNW
         gJSOxdhZ9ksgBadk/evbXybqIHy058xW/UPFWVeQhhVW60V/fYEN2PyCusj5+T/zK8Jq
         khv5qcnQaJBQ9Me7C/ahSTEK5d7fJisRg0Z/GxAwpTRSvCFGjoV0mLWgXU7DXNDTJzgz
         Abuw==
X-Forwarded-Encrypted: i=1; AL+hErGVvVjicsTVC7USoBRnQIbAOZj/yRLVQlXx4s8Rw244IEszIXNpEs4YXwV/dA05/QfOCbU0R8J/IMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2YsKUOWorf9HKJ0ZZw6zwY6TLNEJd3AGgc2RdDoZdJ+o43unM
	yRuC/ERrX7Fb1QPCIU2x0STRTQzisiI9rFIxe2TlAk3G37PnvLjZM5s=
X-Gm-Gg: AZFdTZc8rrNSFyetP1ppHkUWJNcmGk7h2V3PHFvlOioacjePKoWz6Tx+fqkQ1vdafHo
	UfSajrcSmJTQxvHqxJDaFSsq5ks6FoMdoDeTSjZgT42lfZJTCGUdxmwwADqp2tCTDbLMT10oD2Z
	vAnmg98nJTa9bkhCa2KNxdOBmRstq4ZEUnfS3cY2eAVfwhvqDJrHcMfwosaEZzXWFO/kewcLLzn
	PEyPD3b9Bv7upBZhq74Usn0JOdPsKUVnl/gsa/t44P0XD1iN+Iz6hjUK7wzovNozl8z43w+bWBP
	dvSWqRxHqg5MIfcXh8/VXz1Z8NeKzo5JJ8DcC2wyp+2G7Zoh2LlDLvCwPM9eJTta3Rf6P8nx0th
	FMM+qTeeB8qIQtUQNPTz44BsqRudVg9B3ph8Q4Jpoo64gyQTCrIX5g6YvUfLz0O0+gtWSb1QE/j
	knB8jXFNhLBlomRpaNR+SjyJcWjDzNPdJpPZKxxTorgxVl8oCYyAgHIXj1n9xVNonsAjE1EgLVE
	wJSqemV0jhR0gjpiJcj8M0jZvJypeDg8+kMD1RU6p6jbFis2ZnhxYThoJmlZC0AoQ6MQZfbyEob
	soAOc6VHhLJ/k/ojseoMox90EI//1pkxbqLGi/f0inmG5ep0rphlZj4H5EBrdg==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
