Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963877;
	b=DsNE6z3480XdFRLI2f/t2J81RI2Wc85fFFlWp8YMelzER592WcfxygcM+VT2xQuBb5Qa
	 4FW4QSFhJeV+bl6rE+daLJmHOAmwKfVUXEoh6kKZczpr056kaLsfeiTiSeUiGEPr2dwg1
	 8icFzRUSElRRrVgj3KBMFx9zbbsxFNTsjWCWlquLHBBIVUJlbJHWprirmE/nD5ayLcbGX
	 2qJvaKtP7agVGD0ucWfTVYpKaZAHCadYHvtnRWT7Cpa8In/fsUhMqhyyojOi10G0qm2vt
	 cwS/VsrJlOS2i9AfqqRgyW5sn3L5v4Oe1qOoFJTqvZWq+SwSqv+Y9VwEHSVGNsh5lBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
	b=3trPOgp1Ej8+O2yeZp07ELktkn2e2cufH/+EKHvE/zxj00t59Q4xkTIVzq1LUXv8jWBM
	 tSKSs3B13uZOMhF1BlSiZ1pOqehoEiq50+SPAMcQt+TQOGiDU1TeFXMHL0ujX4874wSoX
	 GeyJ9l/rZk4d1EpKPBNbk+iudvLO4CwhLrOjJB3kZPULRR19E/emrHLK6ooVug9ucbnWp
	 ErcrX/6d2XWSVQVPiPjIf5FigadieyPP4OYRIAUrDS6UHsLj5dDVi99ZizSfxxZRP0FXb
	 T4CbW3I+G/Bi5o9UdVlKDCLXfbos1wSJ5HwNXSAmDZNllxpc3f/RN4ijvIV9nHrN+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBwo7IvF;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D75F606A682
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 18:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D75F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DBwo7IvF
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f77ed2aefcso6275075ad.0
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 10:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797963876; x=1798568676; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
        b=DBwo7IvFVvxA2xmTcFrAWlLgi6Jh/B7vurGnfDhHREXx3n6gV45Alddl5bC92YjVKq
         v0lyoYAnIwKCvWT8m5IPmxlBvtM8LO9P81i4ChLfrKyrk4nCBR0NI9lThsdqXxK2PEGc
         MaGTQsPRuFxRvMedVTXyU4aELUQ9fHDVx/DGmCSZfE4tBIHiHBssL2frxaaqa32QqqHz
         +pF8l7Vz+PPK6EfbNT2M4zPIlFCH7V/N7MEJknEZqFPD7c9pxgdKBxNjGF8QWe71soL1
         dSmXzFrqJihGFyrZNUWj8FgvTrNI8GhUnDAJyPLP2QZE99TkQH4YHRtjcGI+EvFZ/qtZ
         MNXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963876; x=1798568676;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ym6DufsgrtSZVxLeEzgrOyWGF7Rx3X3dD5x8Zhq/j3w=;
        b=F612PpRtk1v/AdXsbbLRqZ254WEeazhWurILek4Kvc8RPGmxSDbP0rV1O18AY3fF/X
         0HoFRH8D6UaWM42TKtLOzhmqDW99X93NTerriR3paTtAvQBmCV2yhNku1PPZqkUBr3NP
         7ekEbUHtu18pq62NgK2i1S8OpDCWt9OkN50iT9mVdzREGC/WTWAc9PWeInsdjzR5y6sh
         CE1hLoS37oDItJ89zTHJSC8dlJm/vdvodB9jXVCs7rd1QJh+bAGOyksU+ioCsam/Vhvl
         0v/AQkBQWOikBJAOF/8ueVNiJiRUhN8vutENcEX3c24VQlagdBpxYiYkngxFdduDbF5N
         lIPg==
X-Forwarded-Encrypted: i=1; AL+hErEa/QrSMtXFtZH3Mr2IrJ6OcnZivUkRSvo6oRiv4mvGRLS5Tkl+perHEm6fHadTG1HhflYHbqGl7qU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp/WazlQ12pKfdLLLNkMeXEfYiooccd6Si7qvDM31C96MFmP99
	O8s2F8dCDf7CNDAL5ea3ncrk0E7CgKlk4adqLB+q8Td5+H7iHSE9tq+6tOwN7qlTU28YTRx9g1Q
	bWveO41+Z0FKo2V7/IAfISOtYKQzkAbbu8w==
X-Received: from pjbem24.prod.google.com ([2002:a17:90b:158:b0:3b9:c4f7:2acd])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:10c8:b0:3bb:d322:7bd6 with SMTP id 98e67ed59e1d1-3bbd3228496mr687355a91.48.1797963875582;
 Tue, 22 Dec 2026 10:24:35 -0800 (PST)
Date: Tue, 22 Dec 2026 18:24:34 +0000
In-Reply-To: <20261221155332.92609-4-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221155332.92609-1-sieberf@amazon.com> <20261221155332.92609-4-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222182434.236225-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 3/3] PCI: pciehp: Remove devices below a slot whose
 power control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"

Hey Fernand,

On Mon, 21 Dec 2026 17:53:32 +0200, Fernand Sieber wrote:
> Skip the early return while devices are enumerated below the slot, and
> remove them as for a slot that reads powered on.

Looks clean to me, and the lock ordering with pci_bus_sem and empty-bus
check both hold up.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
