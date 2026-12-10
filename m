Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929788;
	b=Un3LNwaJM7YFg0d3fh2mvjqCJsWOWysJNm3LKV3ee8Asjem/timBz0yUEMBGeiXnDRKM
	 J3yW5t9H5b2lzE/i3T8UdZLJ1ZuTAfluG73W42H6RZIb7hrE+/AYb/gLJf7F8K5YUl65a
	 Q/ePUcd1WDGAhoTkh7+9SUkZVjcSnGLQWRELCbXuZa9EYnN/pvUEkkgg0T4AreJO/4dCM
	 5yG1ZBe/DtidPAuEG5YP+Sv2XUUjvQm7jrT3WCGtQV37o9I0CZ90SLZtC5mjH9NgyeU2S
	 6JtRb/ZqzKT6+CTUcLCDcKxViEfZetuuJdd8+iJSbmQDSw3QnShf2mXe0UjtWhT+9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
	b=x86WhPabM9APuufB2jDKE9TXTFn8Zw2XLDhMuNyItp2P1Y/xl5ZtiGtU6bu3MTtlqMd/
	 TkX3YToHbrWFNvVbOVWHrQMmG/05JOZE4sJPPTLuAb6mxJDVohYj7vhWLW1YXDlhZKom0
	 7hh0nhhqt/uR4PbrQq1CNDksXqb6crcoJOGJZS6HbNnKqw+5xposFPx+hp4oJS2H0ZdtE
	 yCVnePZlwk5C3r9xZZNGQMnMT34qDhY5wDVFMAswOQ4SMfPm4HBDR/KGGtfnoVc7cgT2A
	 YYYRtlQyA5/wc6FP9vsMUgkIvA8AmwpoC749yyJnfqjH//QJ3ZleEJ915MSdfcPomig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZXUkUBl;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976DF606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 19:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZXUkUBl
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so146680a12.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 11:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929788; x=1797534588; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
        b=KZXUkUBljEp8xxDMa5EcOUVG3DQEcz0tFqFi9in4PFKZj/H4nmmTpURBMLWvvhPS3j
         7YVJGwOdlVDhCGFXp2DvCYKW8og4+Y2FnGfMpu0rg4UaXgSTB5Ug0HE3aBSpc47sJ5VT
         3BM6t+cdde5j+csngcFwrqx2lkJCIhXKOe1rupEcdlevaCMzpA2aRYHC2ZrSyAKbUz/k
         osSIFzPVm8MJa2kefKw2lzHj2lOojQ7LcEkUwA+wi6OaWcKP1EELI4DYihhMD5VsfMlo
         ONCOk5ZLYDmsvu2D/X6QI/d2xIHNQyCkE1tFpd1cadEyFhZlB1jzEi0P7ylhtKFcJ2QH
         6J5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929788; x=1797534588;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
        b=sc4e0dEQ9+x/9VJwGfe3Bwln+n9DBeOve1Iwlr67H0SDleOGlGtC0DXIofHb4Dtsom
         pLOaQiDcoVkrJC62VOXCKMOFT5b9AKs7y+wskln8I9gUZTZlKhHNcReNKxNJpwBz+Xu9
         Wtlc7+O0+NXVIHKmz7AflQHJ53QzGqdmNLxW7bmqA3WO5HPEYRHnxnU8zLqhiQEpNFCM
         3xbso9KGpRtztAYkRAie9wTLnJvy0vHX6aEVxqZmw4thUtB25JPLLAoStTtjfOgFOHbL
         0rtBxJs/JlEd1GLJHSPKJZkXhX5T/iRjcDDLz7OCVFb0qrZDJNuxzNjsNO8NUjX6N4X/
         /gdQ==
X-Forwarded-Encrypted: i=1; AL+hErG7MaoPkyGFaSWrkf8c4hgkUhHqtStaWQyLiiTN1KQExLCv9iFelLsuoyk5WB1VOEDhmRGB23vIEPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4cdbEAosPvp8IWiS++qlAcJAZRq85aEQTU813H2d0pM8HWJAy
	mv4b66dNnZkVOnbwQPIZi3rztda2HCihf+qAm7Myh8kKqK84W5YvKSiwBbNWuGgzsIqzHz6pJsO
	+hyjox2yoyWQvOrIYxKt1PiVBxwPlpfm7CA==
X-Received: from pgby2-n1.prod.google.com ([2002:a05:6a02:6502:10b0:cd6:23e7:ad7a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7fa8:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-41f3248cdecmr175047637.60.1796929787768;
 Thu, 10 Dec 2026 11:09:47 -0800 (PST)
Date: Thu, 10 Dec 2026 19:09:47 +0000
In-Reply-To: <20261125182239.2291980-1-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org>
 <20261014205117.GA1665327@bhelgaas> <atG61oicHbsLKiib@debian>
 <20261016220900.GA2020355@bhelgaas> <20261125182239.2291980-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210190947.4030724-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/8] PCI/ASPM: Add pci_force_enable_link_state() API
 and convert Atheros drivers
From: Priyank Rathod <rathodpriyank@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Val Packett <val@packett.cool>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, 
	Nirmal Patel <nirmal.patel@linux.intel.com>, 
	Jonathan Derrick <jonathan.derrick@linux.dev>, Jeff Johnson <jjohnson@kernel.org>, 
	Qiang Yu <qiang.yu@oss.qualcomm.com>, Emmanuel Grumbach <egrumbach@gmail.com>, 
	Matthew Garrett <mjg59@srcf.ucam.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Manivannan, Bjorn, Ilpo,

Gentle ping on the note below, as this ASPM rework is currently blocking
pending upstream series including PCIe Lane Margining at the Receiver
(LMR) [1] and bwctrl bandwidth scaling [2].

Manivannan, please let me know if you already have a v4 planned or if
you'd be okay with me taking over and posting a core-only ASPM
series/RFC (keeping the ath* driver conversions separate) to unblock
these dependent series.

Bjorn, Ilpo, any preference on the API direction outlined below (keeping
pci_{disable,enable}_link_state() unchanged and adding a separate
per-state refcounted inhibit/uninhibit pair with Downstream Port +
child device support, vs. renaming pci_enable_link_state())?

[1] https://lore.kernel.org/r/20261125-pcie-link-endpoints-v8-0-19d49c17c05f@google.com
[2] https://lore.kernel.org/r/20261119-bwscale-v6-1-9a9a715fcb46@oss.qualcomm.com

Thanks,
Priyank
