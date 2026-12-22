Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970752;
	b=b6aW1qUb6fOT/4JISZxQVQh+mGdPLYkNm6inHmqFexpDo1NiWsB8lkDbWE0coKOX2VW9
	 OZ3tj+fz/WSmaK7kAQ/X7fhIrHPsXwn9539b6wJHP8IgtK9Jt4QRRB69lTdXylMo525It
	 L5x6svrnGe96+7qzCL5kGnrEcU/shS9jVPX/wYgbLxJLCcmNp6h3G0Rg1o4Q1ZFWl/H3R
	 LmNTcLDb5aea2NAnCEmneFS2yH6ofmbS5BAvyz38YDWSNh7wr/B+Ra+gUmnFp8qu1iRkh
	 jDbLh12DEhBLwczQnh0v70CCpm0EoQaSHJwZnpq/NyAG6ibPAZSQnFY4vf41bTS0CSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
	b=124hq5ovYTsbyxEO5gLNOH9jgI88v54Nd/2Uc4tuENBglYa6+KqyLNJEjkoHGoAF7Tek
	 zXz5DtW23pVlscmKJn59JGaYeVm+eP16DPrTBOHi2K2r9DY9jFbLH61YnVvtczGG8QMFo
	 bVq+lr17LZ/gZaWQcTST29Lr2Em+4tqZ6MWLflKnlTOhATMpImXYz/CIAw9ntYQNzadU2
	 oMnUZXkjPq81btod19QapXsoov/utnioTM/Rvjrb9norh2I+yOOEHyulsyQR3E0nseUAs
	 8Q8GFcR1yP7caCOxg2i/8+Uw/kARbcCo/54JAhcM25Q3zYvsYX4Z116rGoclIsG2cvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzUN3J4A;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF08606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 20:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF08606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hzUN3J4A
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f533b196e9so15384765ad.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 12:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797970751; x=1798575551; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
        b=hzUN3J4ABjGuAknQtQoCWLR1KV/3gARg7HpZyss0j89aClRdWvAtHKGJRkL9l1led8
         rzrbvmoL5Fb8VJwSxOoJBZxDBnUwqss/ViAHXIWVsDgCHznKplt9gx9yck5X/+jDQEzT
         ls6qGksqbwjJnZR3UkaMKqK0MF3G7oZ/9Oow07OZM2BxWVvFprhaqC8n+OjGwCIRIUl/
         ng5hPnxRGaRQafy4CYMrploPWX2kRY3ilR/J6UjJxS5qPPjzm20Krn+NZOuJonex4q04
         3IenmExbtYvNwyoweCFRg4IT0ArVpZP4nTVCcUB9mVdxKamwTySixDatiuyhjAoIBzIc
         ASNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970751; x=1798575551;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6GqkhRTMgKpXqoFhGBKT4XNCcsrCATGL6/Ik28Nb+zw=;
        b=aotxdV6oVqCzjy84sfXI5t4ZOzeIEpdjZXOh8TR+sb3epC5LzKdL/H3gVqSLJrd3c+
         ++GDGpKwi6UdBQKk287zBLPgH78KU/i0kqzZEoQWQmSKUzoLsiC+hjBmz2VAiB99w6or
         L9rsmkDMvRnrUwrFviv0g6YGHJI2Nl5dsGhCmcCxu3D4iKTf2225RwiWosIShFCYucsI
         VVedMmMETV4Qckis2bedwq90X59I5fV3A+EaC4BzpJoHOsVMIPqgut0rJBAoA2Wg6QP5
         0KYbh9nt3J1zrjalHRx0O2SXeKIx+2Ackaf5TrCXdUzyZSytIrXgiIaEFesJwI13ZlC+
         1VKw==
X-Forwarded-Encrypted: i=1; AL+hErEmnBF/NZ0dx1nYnhqMnRNjMNBTOxL8PHRKhr5nCPrNTo4gAIb3sVxG6VbDoX6LsCh3BiGmR93+/CA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjgqaOFX++0K/9APHlzNiAJWeQCNqgTU9okrYdkKWBI2OoE3WW
	UL+TMAB7a4oOenoEsfltrKE36YbyRtUWR+paCs5xf1h2BWX9fjTMOohWqCLrGj4FOjnTZ4xmvx3
	8vAOUKmSNlm01x0lvhEdnCg4gRbjkknOg8A==
X-Received: from plcr3.prod.google.com ([2002:a17:903:143:b0:2f5:671e:7903])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e5c3:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f7722f96ecmr26302535ad.20.1797970750987;
 Tue, 22 Dec 2026 12:19:10 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:10 +0000
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com> <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222201910.464524-1-rathodpriyank@google.com>
Subject: Re: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per device
From: Priyank Rathod <rathodpriyank@google.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "S, Sanath" <Sanath.S@amd.com>, 
	"Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>, "Mario Limonciello (AMD)" <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hey Mario,

Since the UR/DPC issue happens while the Root Port is in D3hot,
disabling native PME permanently also drops in-band PM_PME from
downstream tunneled devices whenever the Root Port stays in D0.

Also, get_port_device_capability() clears PMEIE without clearing
PCI_EXP_RTSTA_PME, and neither runtime resume nor pci_acpi_wake_dev()
clears it either, which can break ACPI runtime wakeup. Clearing pme_poll
would also avoid 1s polling in D3hot before the first ACPI wake.

Thanks,
Priyank
