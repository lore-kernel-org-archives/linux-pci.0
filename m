Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616584;
	b=IqgB+aqOmXrilf26OdAY/5aPhWsUCjxcWBBN51ROmn8tdf3ktyQhL06GFxYPZu9kJI+o
	 FwBft4UEHReyWKxqibomnBQGMI+slADQCPeCFpBLysUFHfXf3j74kslDPYAcPjcfxHr/U
	 kbYp7/myWTHbcfjGkLq+9/COMHjIiZy4Agi9d1jICF5tuy9EuJuG5ddLcW+z9v5FZHrOR
	 bsWCo4h4Tx8yN7y4PF+RKyFQsY1jmHPxwMWVfO+77Okxms9VCuzzNRpa2bazjEEWPTa2L
	 dyWfEH9Ft1rmNWX3LJOKuVmDYjUsYXzfOyfrKvK9GgM0FAxQDwJDSYrcmZLmEwqcz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
	b=P5SNrAQcGRwJfLWI5jI8YnW0oObcwHjA/uoSjj/MXIUJgy8u4zrDV2DUGmYWa+jnY6mJ
	 GenNTKoe8rt+ThvDExbA1xbQCgD5ipNHtA9zdBOVpgmb+akCT+paZ+T03EuwKpIPacpIq
	 xISS8Jbz1Rxlz8EfD47DNEEddESelOYNeIdG9qH/QyhI4qZXxrOmKDF7xettjS+IHSuiF
	 84Yf6UXnveyoI3XDdt2FxPgPkBchjyzDSLP2ycBuk64P4kq5afGJaL83toFVkwAxGmlhx
	 3gHEv9hI/v65S3NXemwgGfv+UsnGfCg93ZVU8UmJirWSEG9AX1usvEGoUC5tEGo4n2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A91606A683
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A91606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so2973652a12.2
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616583; x=1798221383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=af334h2elul9da9xWSfa8vcSZTrxcmJozR5odZfM6hY21Qk81n4lcIoYquN219rIBI
         JDqDfcsY3tSdojtS4GGne2C+VS/wwXeftnM46I2+FlVrmKaLPhkcEibQq1xRuOkLvIE8
         TiYe7kSRpPPM+sMxXm9Qk61Pw/WzXDA/kTt9Zt751HK0d9b5Ow55l+AEtUnzfpqwKaYc
         Ff+asAv9ZcjIX2Ivl+k8ZNsPXbmAPQIpkGKwHrNVw7lt7Y9xZ4b3gmdCFCBOTizjlUwZ
         kKFClJu4IaJ1Sw6CkLyJ+bHU9x4JjsiedNZlhl4YdtDLtZ0TKZ2AxgGfykYPCxIUpieY
         aewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616583; x=1798221383;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=mEEwnQ0vViOK8tuOFqhH0wzTjEo3z+jeQnqzmrfuRXmWXNuoBFdPKcMAgTlF+cTb2n
         w7W+bC9c1hnLrSndrfYq084yRE3UO9FGWxYy3wfaJ1u+RLasBgC8f4ojfg4U91xoXioe
         WBxbG4TvP0OSsFvf09FlVUI7hxbRr9ud7K3a4qPIs8xYACN3rRPWPXTz+skQowV+RdMF
         5goqet4rceGnZDJ0B+YcPysRJpVYqkNVOYfTFsbs5YaGHzlwuc8duZSzjWUfKRbG53hc
         4z4P8X17QmClz+IRyvcQTQFM2JYesjtrUI48N9OEXIEHkTv8Te+setXl+R23HqoOfg+r
         SwUw==
X-Forwarded-Encrypted: i=1; AL+hErGywbD+Bq+YbbLzihUrRWNJnpbxRp1NtLtwYTSob4pwp0e3Q8D7/B1G+XwnuaosTIrfNDsEZXsL4Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk/wmPDl03pAe9w4Yg1UXMySbWgBMXIsHh3iUFt26ovE3BLtU8
	BCNEMvCyupL42Mr3tUjX4Dswi28nyZob1TyRTJZD1GkIotiHeD9qYOZRNKEuHZOktzclFql3zwB
	L0dy7om6qvq7MPy3sqXxVdEv/kctSvTOoEg==
X-Received: from pgckw10-n1.prod.google.com ([2002:a05:6a02:8d0a:10b0:ce1:66cc:4350])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d9c:b0:3e2:b561:2b23 with SMTP id adf61e73a8af0-42b44ee3c9emr3348054637.18.1797616582883;
 Fri, 18 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:22 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175622.1886383-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

Patch 1/3 looks good to me =E2=80=94 PCI_VENDOR_ID_PENSANDO (0x1dd8) is in
numerical order and the existing pds users already include
<linux/pci.h>.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
