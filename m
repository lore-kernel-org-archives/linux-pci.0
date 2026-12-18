Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613236;
	b=2ZgKoybSEUg75uL6xm+8xNEvzW6/LFkNLzV1hVi7xm/WjYDhDgZ4YR/QXXvHQrwMxIHN
	 oTZWQo7GqIq6CyrrueXmD4TSdz9IIn/D+s1L+9Oul+YAuHh2jIosLNtqVnEoP1SA1Bi5a
	 58TCS8m87TvfDYvbmC10txEbDlu7vKRL1eCpa+PtX2I84g9Oi7vY+7JsuqfdkFqkXvKOx
	 vAVu/xRmEn7MNEUMLUyrcVrLX46WrDxC1guKBUE0nGD5MV20Gi+1UAka4Q1pro3WO0j58
	 pNTxCCc3UOcUOVXzPMtneu6pEprH/CXQcah1v5sMxka5a8E4zbokM9PVVwLV/8PhZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
	b=4G0t5e00QU79eijZOzSW+MqOKBdeTP1Ghu0YCtIV0gKM00uOPcOty5EjpAQb3uWm9ePB
	 IsKxb9snIbEU7Vpcv4o9TrgnNji22y3HcZCDxwGJ/e+wfZExw2FHEHYjXpvrWdNPP32DN
	 XJufxVyr4kdsBF9QsROBRchpDkClfmN5bVXbsPe+RHdpX5cXGb1C6d9bunzSIahKCOWu+
	 uc8y8vNPT/fsuCENQ+7qJkEAAhPTW0LxRUEov3Tc3t4Sr8JB1QINoo96IybSJbj/EQyFh
	 2Vo3WIT5Uy8/FzrTe5Hf99SJ5GOQDRh5kJPIp9rAHv0OxiRzOCl3SMigSYUMibhvZgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2c0JI5b;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7757606A333
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7757606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2c0JI5b
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce412136ba7so292275a12.1
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613235; x=1798218035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
        b=Z2c0JI5b4ppkxnYhwdgKMxGkpOi5dDjC05isptR7/tE92mFsZHKAOCBylri51g9ODz
         Ry2m3/eo0IYehNGlHjSNg66FydsRWxPGkB0YeYIHP+jq5wN7KDhTxxGnFYaPhay2U+1L
         g/KBicDXwKVe6XySqH0a3SXQgEeA15ZDE8rVJKJ4smjxGluLHx1nhOGUEv/qp30iX+Uv
         zRW5LjP5C/iEGWf0xJwGncLfXSEHfC2BMod20mlxeg/iYu7/PaAfd0yaRt1pV12/WLSG
         6cl2KleoXW/A5B83LvAXBjjrEU/LyITGelvMykuUeON944bA57NpZ/qj21CgKy1SB2im
         l+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613235; x=1798218035;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
        b=sxk3PaCzM0XsKxXJthu3ackmSPQuKeXZZVSy+yb5ltXRStyvSJBo7XC7L57oCiGy0G
         54lZtQn4SZS7lygQmRejUsBZMdI3flb3LWsb/UXdGPz60GZ1dkDW7E+g9fp/Fau/EzYH
         GYdJU952QALoH6WS9WR+pBpYCHVSthWeDceu3tBUGoEw+eD7je/WYI6q3W9cRJdTz527
         meA+KmLT80JDfBdnXflmiFwDzuZUPSTFS3f8EA4rRzV/fhlEast1YfEe+ws2scgi1PSY
         wJ7SHtLlBu+ixXyTGPD5m1PQ+pN11RP+IALyqW65g0Fc7WFfxOBz7ajVRRjXWXI575zP
         yeVA==
X-Forwarded-Encrypted: i=1; AL+hErGFWAj2EE+CIWfS+BW7uY+kgg+LOUTV5Eaal+ElPUQp0yhlxAEZqRuJCNOfSxmjp65ZWAw7tZm4crg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi6Q6XFejOavivT8Pe3szn9nhOf+cyWXLo+uUGoeGg5OO2Qf5v
	/rEXmGnhp5mCapwxi6+/Cqow3Uuw3TJD0mOyd56mJWxod7OfRxbeKgN1hVfW20mshkt7ncBbAtm
	a3CWVx1qlAA4TkD1yVVVN4MdO7V/rrPzaow==
X-Received: from plbmz3.prod.google.com ([2002:a17:903:3503:b0:2f0:fe7f:9bf5])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2604:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b96fad1272mr4455792a91.2.1797613234844;
 Fri, 18 Dec 2026 09:00:34 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:34 +0000
In-Reply-To: <20261218134501.3198-2-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218134501.3198-1-sieberf@amazon.com> <20261218134501.3198-2-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170034.1260913-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/2] PCI: pciehp: Power on an occupied slot whose power
 control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Fernand,

On Fri, 18 Dec 2026 15:45:00 +0200, Fernand Sieber wrote:
> At probe, turn on power and the power indicator if the slot is in
> ON_STATE, occupied and its MRL closed, but reads power off.  A port
> that reads all ones is not occupied and is left alone.  Then clear the
> presence and link changes the write may have latched, so they aren't
> taken for a surprise removal once notifications are enabled.

Looks good to me =E2=80=94 the MRL check, `occupied > 0` guard against 0xff=
ff /
-ENODEV, and pcie_clear_hotplug_events() after turning power on cover
the v1 edge cases cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
