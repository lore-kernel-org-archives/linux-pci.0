Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975497;
	b=jugXr9z/jehgwrNXIMPMW9pBmiC7I/LmPIapo0YD5Fi8suOgsghK1d/K3C7w848FT/9i
	 m/+JyTMg1AWl/7zr6u/soLRskesEYduKPxxNhWav3k5hg2l9C3IjrubdUvKnkSsWvQIB2
	 NOez/v5Z1/cY60noC7GtnuLnUZ7OOhdtQlnsg/uhw2Sipb7yjfIMKnWYFqoUTY6KAoAjr
	 d429StG+nBljz3k3o/pzFzgL4IgLthd2mvEXGNufgCD7VvA8ftDlLHsd+5OxZlmQlpIpT
	 d7FIVtfmn/C5tBFo0MgPRDEqAMHzuuVA6bn0ZEVMpxNkro0tSoqABvvzv9c6IapVHOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
	b=lMyOl8SuzbuWklGRmriG8FFqvkUs5xjO1FhsppDeCGMopSxQIkB+9oluLcA3v7qi6Jjg
	 qRijjmQUia1mVRrpQWvT36m4Z6CfTf6IkWir2stHEx8Z5iXCvEUPiM88jj/6FlZwlA9Yv
	 lfWudQ3BCzhinyaovnd6q2PIKX+hLvWfcLq4LmuJEycDiNZ4CqDCcPyvyspp9xB29XOaq
	 gdGCjVPQeHcqlrbcW7Qrbn69GjrpAb8m+ivBPrTjU3lxIGINc4AWUWIR+PjNatCn/pyG1
	 C0uIC2cH5AKl62JpbygCvkUw3GCdPVZQOTvgZ/mw7YmujWiSQuFfkP9/kQWJqdK77Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PDqs2Ecq;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4571A606A333
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4571A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PDqs2Ecq
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1422446a91.1
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 13:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797975496; x=1798580296; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
        b=PDqs2Ecqo1eg73p6NPmGkMaHSMbbRlzETCk6Z7p+WeTnFP4BT2VvNrVPlTC066I1Ml
         gl3UkkdkG4oC7ZSsXWrtFHtv2QrfpV609nGirqR9Ydd8hylH506WFw/LheBRs2mrCB/F
         89DMnewJ2flFEDgVuyV6ruar6oCgE0uZJm3T691N8WLXdivurogHh/Nl5eOwr8Nqv2UM
         gdAtdBDO/lFXa/HGiutHKYp+NamkCdZIUVEcQhXO+nTLdtgi3mK3nv09tKz1oCuvFDiW
         xtklcRQ6IjHjGGVTBIH4Z8uD6q44ah5d0eWXDCO1ki6JJXzNTuS3NT5Gmf4Xevsbq5g6
         bY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975496; x=1798580296;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7txeMCC/CkvOSvFuVZ7OEXox4y/Ac6fnCEJNC3KyKhI=;
        b=WZWWl51LrcoLj/1xsKosSmg8obSlVM5Zo8SM4LsSDoqOozLoM644NC50i2qmhbjyX6
         6MeCdM7ua8YFv/0FTTHmEk283etU89KFId9i1V/9UbH66LjFpoOVXGpirgEYoIbZndtH
         TN44UlGCTRLwpuA9la8rd0uWzz2wSKkjhzsnc/ce+fjdwRAh8ijkLQwIxa7REnofH9xK
         3swVlwHH65ruGvXacdA8y9Ad+1MV7nJnIt7ikIdJbtmVt3lnRWJCGW/jRxme9Rf1xmXN
         lw43oi007WK1aYJfR3qJKPDjiN84OGtMnpCmJf8atZzWaB80N68rZ0OqxcyqwufjwIu3
         eT/Q==
X-Forwarded-Encrypted: i=1; AL+hErF7duLY0NBJqMlZiV8UP43cLTpVnypzWGqGXvfIpk60mATLDUTWByPZiyLosrjbDYsht+LWhgzeHxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAk9YO8jN13gSbG714+Cbp69Cq5uV+ruoUcDbXg5lDr8zv0NbL
	lrmNyqT5AjFDIUE9uI090dAXE3muyusfXrrkR3wKqp+wdN2H4j5+ivcvFWBiUfLjFzrtCI92jyx
	sjUcVPIHf/Kg5AyKIYGSaGjekbD9phlmu5A==
X-Received: from pjk8.prod.google.com ([2002:a17:90b:5588:b0:3b9:5669:94a9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:d153:b0:3bb:aee5:4a4f with SMTP id 98e67ed59e1d1-3bbbaebb14emr2138275a91.9.1797975496329;
 Tue, 22 Dec 2026 13:38:16 -0800 (PST)
Date: Tue, 22 Dec 2026 21:38:15 +0000
In-Reply-To: <20261222130110.2516381-1-zhanghongtao35@huawei.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207125723.155345-1-zhanghongtao35@huawei.com> <20261222130110.2516381-1-zhanghongtao35@huawei.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222213815.663324-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/3] PCI: Lock reset devices from a topology snapshot
From: Priyank Rathod <rathodpriyank@google.com>
To: Zhang Hongtao <zhanghongtao35@huawei.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Alex Williamson <alex.williamson@nvidia.com>, Alex Williamson <alex@shazbot.org>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Dan Williams <dan.j.williams@intel.com>, 
	Keith Busch <kbusch@kernel.org>, linux-kernel@vger.kernel.org, liuyongqiang13@huawei.com, 
	zhangqiuhao@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hey Hongtao,

In pci_try_reset_bus() and pci_try_reset_slot(), the save/restore
helpers still walk live bus->devices after dropping pci_bus_sem: a
device added concurrently after the snapshot trips
device_lock_assert(&dev->dev) in pci_dev_save_and_disable(), and
list_del(&dev->bus_list) still races with the walk. Iterating
context->devs for save/restore too would close that.

Also, an inline array in struct pci_bus_lock_context would avoid adding
a kvrealloc() -ENOMEM failure path to aer_root_reset(), and
pci_try_reset_slot() walks pci_slot_resettable() twice under separate
pci_bus_sem acquisitions.

Thanks,
Priyank
