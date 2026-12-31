Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694650;
	b=KsGVEHfPcN5wwY6pbuG4qGJDWiXtthjZZ21k8jdflBgaorRkgNgabzvj7WK1qMXCfThj
	 IViAYer9dabbGzdr3xCqd4zeVyaUPBAcfvHFxHz8RjSOU5jeemVVOUj9WFcCUInnTuhOS
	 +AGJsnXE5BgelyyNcL/E1riOVLJSqZdf2bd0qvaY+9/V173yBMFaeZoSUg+vXIkGcMpOz
	 +S/UYmmGajEdpfeyRCPREtpf3rXby3NORt3aVFdl3/K3G+5Q1lJLRaQIhHH/eoSAhHFDE
	 8FqlWoWgvJ67InzsbB4PltRGLDmXw5PePFWr8Zxg4wNUjxTZiaO1l9t37HeXa++7q8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=;
	b=WJOv3xI5iSaicL1C1chTHweEQdlWA2aNVfWgrpOyMPVu1Wh8C+Qx6X+YN/iIW+MWxO5M
	 fZ1W0Nq1gynSbgxJS/JfmhMAp2G/LSIBeGxliD9e6p4ASm44/K1eoeCgc8IxrWX7QlIae
	 8vG3xzaeOzKEXrsXaJsm7B+WqPcZN1qUPJUERVXVabArV20k9AqBo1U9UR1RgFNWuARP4
	 RXvwY52mAEA3PSXuwE6vU570kfZkwm/oUr08dlxSWrvd0wfKVCHnGNizovWvIOodn6U60
	 g5fAagZN4yce1tE0kWHRnKUzVMVxsfmblvCsNO+h5NqXyYiNGU+ozApKnqpz3gMi6VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IS19RA6c;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A344D606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 05:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A344D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IS19RA6c
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso3251315a91.3
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 21:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798694649; x=1799299449; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=;
        b=IS19RA6c/rXxe9q+YSMhb/eEvLV0gaD1xnRAqQO2MmvHLlmqBTn4xhqwqhTtWgGp7A
         iVxSfYYl1pehr6Q81v8hWT6bolO0P/2LVsyRJBdN34UkB7DV3DPfeLcPYxoDIhPYUZAl
         Fq6MeCnZ1fcUutiFqhBAjC1YEtUJ+Skc4Aci/8RC1VV007bjc/1boiwekxnchJo/9/Za
         2LNQwhsHdy2A3UvKcA1i8TTJ4bAQbUA1tb3QEZLKdOZVad/hMmzLKk9vsKHqHU/Wdi8Q
         81jRb7+8zis3CMdoLr503ZkUL44N2V5Nga1dHjjvdotAgWqZMyKmQaTuxvTfL2qMVGhi
         EARg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694649; x=1799299449;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=;
        b=OXPypAyVHxcGMIuOBVo86dgxeAsd6qt9cO44kdlej441FBjk4S9CMTP9o9tm1vIoHF
         CPlknznsrO4fLiJpUNyCRADCSrO7wJs9cOB4ImEu846fdEEPhu+f96PR37uAJu7H4Ijv
         fHGw0Pb78qCYcDId6ONvJzcbloasEWiRe/0NFR3iwcP5IvFTjU0crRvrrEYeSAx++51e
         1U1lRkHMfWR1fRTkqkcWygTPBDS9KSdtpkHciHpAAlXgegl2Swtjp4N+PgWip+/BkQ3k
         3xGjUsgPi+dd2nA+L9H4Q3T/gojoS1LSNcWOE/Xe1rMUgrbJRHpjadApjiUz1aHCgPWl
         uaRQ==
X-Forwarded-Encrypted: i=1; AL+hErEvpEPvOPKOboeOH+1KY9WD8R7PKDGOt69ZBiJER0q3/qypDxBGOsCNZ53nCeG8yuHt3oxJICDQCzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPT8fHt530VmKqkTj/+ogi+SUrEMShm9DluIH3nJ84/Stf70iq
	RCtxzDjDaJgPoYh5+ZK0yY3LHtORrTqIGqfstoA/4Oqi4w3k/0B52s8r5Hkhis5d2zMlPGT/kdm
	vrtucxodJLc1kEJJuRlreY8M9ORy3ApGDrw==
X-Received: from pjbgg13.prod.google.com ([2002:a17:90b:a0d:b0:3bb:9f07:1f23])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr17988215a91.0.1798694648735;
 Wed, 30 Dec 2026 21:24:08 -0800 (PST)
Date: Thu, 31 Dec 2026 05:24:07 +0000
In-Reply-To: <20261230100616.927035-1-diangangli@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230100616.927035-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231052407.3603797-1-rathodpriyank@google.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
From: Priyank Rathod <rathodpriyank@google.com>
To: Diangang Li <diangangli@gmail.com>, kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, 
	sagi@grimberg.me
Cc: Diangang Li <lidiangang@bytedance.com>, Lukas Wunner <lukas@wunner.de>, 
	linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Diangang,

Leaving the controller stuck in NVME_CTRL_RESETTING on permanent failure
is definitely a real hang. A few edge cases I noticed in this patch:

1. `!pci_channel_offline(pdev)` misses a failed reset on non-fatal errors:
   report_perm_failure_detected() in drivers/pci/pcie/err.c does not update
   pdev->error_state. On a non-fatal error (pci_channel_io_normal),
   nvme_error_detected() returns PCI_ERS_RESULT_CAN_RECOVER with error_state
   still normal. If a sibling votes PCI_ERS_RESULT_NEED_RESET and
   reset_subordinates() fails, pcie_do_recovery() jumps straight to
   report_perm_failure_detected() without calling nvme_slot_reset(). Since
   error_state is still pci_channel_io_normal, the early return skips
   teardown even though a secondary bus reset was attempted and failed.

2. Race with an already-running ctrl.reset_work:
   If reset_work is already in flight (for instance in NVME_CTRL_CONNECTING
   or NVME_CTRL_RESETTING) when pci_channel_io_perm_failure arrives with
   pci_channel_offline() true, nvme_error_detected() moves the controller to
   NVME_CTRL_DEAD and re-queues reset_work while the active instance is still
   running nvme_pci_enable() / nvme_setup_io_queues(). That active instance
   can touch the dead device (and overwrite saved_config_space) before hitting
   out: and running out_dead: a second time.

3. In-flight scan_work from NVME_CTRL_LIVE (e.g. s390/EEH):
   If perm_failure arrives directly while NVME_CTRL_LIVE without a prior
   frozen transition, setting NVME_CTRL_DEAD in nvme_error_detected() causes
   nvme_dev_disable() in out_dead: to skip nvme_start_freeze(), leaving
   NVME_CTRL_FROZEN clear. Since out_dead: doesn't flush ctrl->scan_work, an
   in-flight nvme_alloc_ns() can add a namespace after
   nvme_mark_namespaces_dead() already ran.

Thanks,
Priyank
