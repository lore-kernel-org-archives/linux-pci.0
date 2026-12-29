Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506873;
	b=lc9f37VTDqukcGp1wGiBC0pnCtgABEZJlFsLmcgoc11ywied+uFyRLY3ilZMy8J47/Q7
	 UWWij8XOQ0oWsbrSmz3EjlWbt7bUHIP6tW/ynEZv/3TRNOpIfQioDiITWyb2cCoWYsigQ
	 a003D79kv8e/T8a6gv3fhLoy6bnTXJqvl7O/7sBex7atuVjB5M0z3hVNkAmCD/IzIFmR6
	 zdh/0GYapOvchHsY/nUaaeJbjyEp7NoS7UeJ5e92zy0Byd7pYOVfaD4x/MI85EoefKRng
	 Y39oHGE/Cm6rfc4y14bbN4Uv/D/n8PnKkMAV1FFPqHz7JIt4quSuUFc4/Aif+Y1TExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
	b=dXYcRyqK2U4pmUduamPU5oRcm9S9Fu6Yq2Hz21/nnXaw/DDVBF16SkmPeSXdtI8py2ki
	 DhN9v3fVTAydNNRp7V3DpFBeY+cNOndzoD/so6nNkWJJZggYiAmT6clcEGGxAwq+DEZnH
	 h3WdQ8Yr2rHmGe33hFxhbuUPLzQWVFj48ep1KLrwNXJKN3G23SpYF0foc2lodSnwEhOTz
	 GO/X6teJiF2MTCPIpaiub2KuMGvvWaG1OOvie07HOvPP2V28tdgSVYY13Me+20SRSY/ql
	 1qJPoST8sGMd1NIfLvyuN5RK4ih7gMQlF6kqMfrzmZ8YPrVv1rEz3Yld7k+2ILEs8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFo1RAM1;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD8C606A31F
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 01:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VFo1RAM1
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so4089805a91.3
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 17:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798506872; x=1799111672; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
        b=VFo1RAM19u1DzTsflHaQSfDo+PmOcCV0Sp2QxQtj1eBPNE2rmlbz/CvAoexQRGuwzo
         2BxNWxpmbXxqvolIcmFFOzvuqjanJr5KpB1zTfT9HDi81F06pS+MH/Bel6bQI5rOgNsH
         ipsU+J1tBt+Im9lcp3+iStzPQkHN4VFam4Y8kTcNE0Dv7UGXH2W30zaIeb48vcYnpUsv
         KuuSSYYs1DQ/UNbN8x5zR9OXH269FvxbMwiJB9UpNlUMz9dIiDgwOwNF/gARrB3gJ1KX
         ljJAaFcfjUePXyv10rZRATEst77xge9w08kr04YsVAYCqiXh6srXqRvPWfYEGO4uAwFV
         St7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506872; x=1799111672;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Vgr4iJ+y/iDZ5tm7gfSeFpoqQW/hhbOxPeJGOtLzgk=;
        b=SSOaTYLNbtaZjMeZzOkUP2ZHgN8HeQ3udmIp9zxGTOWpmsSA1VyMSiAF/HA7sR3dUt
         A33lKKUIcItN+KPpu7v4c8b8K7EiieUFPtnie88aI/WaSPsUkgSY0uKRtIexMQ2GpZWO
         aRcbYd8occd7uP3ngOXs6tO+rXS4x/svC5M/2bwASPKfH4UDEJlf2vmaM24pS/YHoA0h
         K9l+Dy3pB5kR5SIfyr7GErUg8y6ad4oLEcVJZGoMjWk74oPcgekMINGrWGKYk1zh1FIo
         ki7YTS5ERfv89L2e9lyeu/0qdF0Azf1BfEjbCRn/QKZb8F2AV3UNsJOCdD7KaM1igWNk
         TXTw==
X-Forwarded-Encrypted: i=1; AL+hErEP4A7u57/vRTARAWvxxAoouYl8o3RD7lao6wDoU5g+RRlr/7ng+GOmdHGJSA/oexWH58+8bAUhvpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfCSMwa0EN/XgFfpXCxxl6tfVFQ+tWHB4P8B1wLm2/e/H3hH2m
	Ib9YEFZHWZsIJxs5xn7l4E1tve184v+L5QHhTuRKWrdvzOSh3dXoamHQKBcXNFLOo/w79GQlQu2
	axgCoxX4g9La690RzWiGc/YI91JODf4P+lQ==
X-Received: from pjbch17.prod.google.com ([2002:a17:90a:f411:b0:3bb:74fc:5527])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2ccd:b0:3bb:aacb:d5d0 with SMTP id 98e67ed59e1d1-3bbbb487c57mr14227671a91.17.1798506871639;
 Mon, 28 Dec 2026 17:14:31 -0800 (PST)
Date: Tue, 29 Dec 2026 01:14:31 +0000
In-Reply-To: <4ace4090-4cde-5651-d85e-98f374aaf93c@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217221320.2220719-1-rathodpriyank@google.com>
 <b59395c4-855c-8527-91b1-547d1e790334@linux.intel.com> <20261223195744.2722427-1-rathodpriyank@google.com>
 <4ace4090-4cde-5651-d85e-98f374aaf93c@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229011431.249330-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ilpo,

> But since it the first step already worked, all you need is sorting the
> add_list/realloc_head by alignment while adding entries there should
> help (with this series)? That might be enough to cover your case and
> hopefully it won't trigger some regression (hard to predict if changing
> order of allocations is enough to get some setup to break).

Right -- on top of your Dec 9 series, alignment-sorting realloc_head
would stop reassign_resources_sorted() from repacking the optional VF
BARs in LIFO order.

That said, keeping the pass-1 assignments via the
!pci_required_resource_failed() early-exit path (removing head's
entries from realloc_head) should also cover it without changing
allocation order when a real fallthrough happens -- though your Dec 9
series and pending assign_resources_sorted() rework handle it much more
cleanly overall.

> Definitely put them on top of my series because my approach has much
> cleaner restore. I'm not entirely sure what remains because the patch was
> a mixture of things so I had to trouble in distangling what belongs to
> which part of the change so I cannot say for sure how the other changes
> turn out.

Sounds good -- I'll rebase onto your Dec 9 series, drop the save_head
restore part, and split out only the remaining minimal piece cleanly.
Once you push your pending rework to git.kernel.org in January, I'll be
happy to test my SR-IOV + Expansion ROM repro against it too.

Thanks,
Priyank
