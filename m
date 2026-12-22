Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965932;
	b=WOvb6Gky8wdO9VdxYVdTdXLsCk1hMqlRMqUGXQ46gPIyf6phUIDp6BHfQZSvMWTgOV8Q
	 S2bUcSNQYH406DokYLOek1BpIIU8MoNw2MX/BfgbfZ56+j/KmyYww8AZ90dz3WcBsM9EX
	 KtStjvXi/ezWPrMfOEprdGK5A7EBwE8S6XcDxfxuGm5jB3f1fx3xmF0QSptQmLg3SfWM6
	 ZTnsoqy9qjdRSjuFndqy5f4acXvR0Ugo9NZ+kSvwr7E8m06TaJuVsODRtbrzGzJfkQo3r
	 vW9cvxftETCCUJRn7p93oVf/JvWL5BeHGpBlWg51/iOTo13SYh2gDe47m6aEDFIX/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
	b=VZllQVZAybq69k8882FBavJ5DHe/Tnsl+JU6dkpO2CZhxvmMy8HH9oxjjU7H1eRArYTU
	 ZHaKMRBP/zpGd0KkHzRXjA5a8ILOphGvpkNrH0wKGSmvjuNcsefyNOiq9nCCWayEo1SGG
	 QUp00niEuS023ZII8ixPI+dQKAYie0Tmb+1TLh0KelsWrS3M3cXcdY2ljkLxUnCHrJ7IR
	 hByNsrTmiIJ05qkdRLcAPAkeN+ImExdA4b7XfgV51FvUzddjoznvK8UbNzXsFZD6jIrUR
	 9kjYQCCFpw9ZctO98Q9rskBm5ljJ4Dfw+BuPs/AR9g6IGirUityNKAkD9PHfW9+yMOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B48A606A33A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 18:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B48A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f400b34631so17421055ad.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965931; x=1798570731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=o1QTfFaACUypejR5wT51C+ogxNGcY8IVSSWDje1+aXUh4OCrj7ea8OPGeUc26dFl8D
         QtUbcA5Igaj72dix+yspR5iT7GW2jamSFdnTuomGyhOO/h6P1/yMjepZYMQ2eF9SGlG4
         4lXqQ470/ec/3ZXeMvnouCjSgRJsve77V4UZ7g7slVBrTlY77hj8aKSr6pey/TL410FA
         na8N9tCWtYStXNAH2HJKxny9A9fDxBYdUNG2GOB4su5PwxyBYJziypbiyL5bHwPYc2KS
         JxIkpFAlc9acu+l0SrGtyTNtlnyn5XAZKMXDN63fdmNmg3nm9O/+xh/hui16txqSDwuH
         pvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965931; x=1798570731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=22Qoci2xzgmfN14YslvcjThiGKzXyVrIh9DUP8Csz9L8hkm0dEPnUWzFaHlEPxzlUt
         riMvhLpE/7NEEuA5yGh6VXNIpkE7I09/yAR731yCbekJIqaSn+maPP2Szux9IDfXFey/
         BjEVltejS3nsvP3q+1ZsxpDMtisHNfDkUCQnd0YO92LaWSAB8GOQc10pThjGNIU8iwcz
         yY80XMHY3eVleI7h3abMWlss9PqNRgAJ1eK7ngm9KTwTDNNMgD/xzCI1CHzUaCgCo9oX
         eKNNeX8ipSIrHSpmqdouwS3r514m4DOwaZdGe9+uTPmBYu8UVD1VUQzqSF9uE3vG2+Cj
         3Ziw==
X-Forwarded-Encrypted: i=1; AL+hErHYfUnoEEB+yBVkK9OQj4FsGB7fcj8cIpsS0IeQPpWB6LbFwYjyf273P86gSBn3Z/rjtQnkMc+gLhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4IqbPXyIHDlB9dz+OMcoqwJY05zuAIiot28LEIifjIkVTThWp
	vZuCfid/I+awHjPXceOiNEKmr/9y3XllvzuLPeE1NrzPl7z8YB2um12MDg07fsQMjx5n3is+kJc
	h2qsx0n4QtJMIZ6RfqmM39padEHCoIJJMpQ==
X-Received: from pfbkt22.prod.google.com ([2002:a05:6a00:4bb6:b0:896:c545:14b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr2796248a91.46.1797965931350;
 Tue, 22 Dec 2026 10:58:51 -0800 (PST)
Date: Tue, 22 Dec 2026 18:58:47 +0000
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222185847.321391-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
From: Priyank Rathod <rathodpriyank@google.com>
To: Christoph Loy <loy.christoph@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Christoph,

+1 on all of Sashiko's findings.

Note this also conflicts on pci/next after commit c72fca32f8d1 ("PCI:
Add pci_bus_size_and_assign_resources()") updated
acpiphp_native_scan_bridge(), and acpiphp_sanitize_bus(bus) in
enable_slot() only walks &bus->devices rather than dev->subordinate if
child BARs end up reset.

Thanks,
Priyank
