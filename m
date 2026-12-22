Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963877;
	b=4DEMZ4fAbjypdgWcF3xhPHPSgjxfMFCqtFlO5bJPJZy8559ebjaULZ4oVgZJ7cf5aqeL
	 +KuFzaC8n2IFZmsozEx3NrWFb6h+kwPTvLgRBW/FkSEcrUYQkssgytb3Dh25l5Cill4cK
	 NOG258NkebmmQgoNneW+mXX+Oz/OOGXSytzbuv1Y2C8OcY4N/mJuBx6IM4BIQVALhGemG
	 qJqCFKxd3k7FGgMNs1TFPQBUe10jt7cvgwJoFK6JKQsfHt3vTpXl1YS/fpwvh+oA1t01H
	 QDEnf0XkuNCNA5dd9B5utFEqeVEH5ji5CCh5R2tefYp2sVIPo02FrBIA0ZZsag2Elag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
	b=3XGa6V/fLR9xjqj78JcRjGeaGNE+UrkXwUdYyxeh8oHezAJW6rPxKNX8a8bZb48CiSHM
	 bQRe85RoI+MTGDdmGkkrenPHJZ9K7cSFxTD1VyPvx9pdEVYbFXIumShNCaEUxU0EjbGej
	 1o31V7uCeJbFMNYbO+F2mkFoa8o4c8jRgzXMP5AS6mJLw8yzgh6leIx2wd8PH7Bgxj6Kj
	 EH8U1vrii76D2lZ+s1w2zC3zC/UwrxcjDZyFAKFWh73Z0xqeg1IFw4Dy3JsnSM9CtC4qN
	 pfCiCRzaUqGFt45uPho/4xyN75lYUb4KDShNO8dg318POjqQdJA6T8MB+Al6gR+G5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnIG5EjI;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F5B606A685
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 18:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F5B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BnIG5EjI
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so881646b3a.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 10:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963877; x=1798568677; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
        b=BnIG5EjIoGd52ApwpR2CH39H5IWZTkThWYLLzWxRQHXCXX1bDju2Eegj/7FywFhxTs
         8lU00usfe5RHVoAnl4XBrBGMzXN6z+BNCW5OJo9CD40FdfXHOO3fUop+dirpQMIkeLuC
         bIdF1CqZy5/G4/3kHXCNj16zCpZJWeNppDetDt4u1dGtRThEtePzSNARLyMJjjXqW7zU
         vA3Gx7kEiW+i0uzFEQB9BZN3Vue7gU0C/Fp1QsWJbkhap/0zhy5jnyRCJkEgzgn/CgMG
         6FdunShE7bTPnJOgpYjm6t6nAISTBmb2MLe8GxGoE16CLbaYKKFcbznD3pyuI6K2WJ1h
         ZT2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963877; x=1798568677;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xw3YFUu9mBiJ12kV6R8N71K1oeQm0jBhuPwHrzFP3j0=;
        b=M3oSj2AOVriW83IREq7HgCme+ZE5/Il+OzmjHfbhmxk5E8SfpCPRPtQhmVSXSTjm2d
         g9Oo9+ISp2k2Z+ZFfcWiNS37KpuP1FGkHLuVWhmpoCPCgx+UHaGbXZs7NqNUpO63fMT9
         lU5eWzTGvm4MXh4Znz55TGRekNxf4eQEOnCVKKqxNOSVblYEj2/E7gy8IEB3l99W4tza
         I0tjR7PgLjZvf0ZMNiqdqCQw4Wp0dmAWtuPcSlTmAZhkbBLvV88DgSu0s79yGtOx781T
         RcH6GAXM+TowbdDmUiF4OEVnvnMs+RaWY/7jAHtHsC55GTW+LKE8l3OxJ+oQ+vSUryEA
         qsbw==
X-Forwarded-Encrypted: i=1; AL+hErGsUyqcQM0lDviNpGKo/MpKLtuXMM9SxgNg3TIheBPRrR7yQCDeSsvm9TivRSDzOKI6m+dBLRtWS0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQkrMGhgltO6BmEwchxJVgOspolBIChOdF4QHjk7MC6+M/DdXc
	LYijM4afu5WdaRPS+pWfU7lwOUwb5Ftf4c1V1+mwqZr6pzAnCwIEyKnXLmaMuJpNwgxbmX39W2S
	yTdukjUiGced4C9FQ7+2hGHtgPrlCeJGsJQ==
X-Received: from pjzd15.prod.google.com ([2002:a17:90a:e28f:b0:3b9:3d8d:72c1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d51:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3bbbb0e7ce3mr2313998a91.18.1797963876583;
 Tue, 22 Dec 2026 10:24:36 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:36 +0000
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182436.236534-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
From: Priyank Rathod <rathodpriyank@google.com>
To: Gaobin Huang <huanggaobin23@semi.ac.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Lukas Wunner <lukas@wunner.de>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Gaobin,

On Mon, 21 Dec 2026 18:23:06 +0800, Gaobin Huang wrote:
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.

The reference and PCI_DEV_REMOVED guard look solid against both ancestor
removal and concurrent writes to remove, and keeping pci_dev_put() outside
pci_rescan_remove_lock avoids any lock-order or release issues.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
