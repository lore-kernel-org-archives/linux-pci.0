Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914750;
	b=ha8vZi6o+EmoaYL8Za84ZJl3INjNfQNWNr8+/dvkW9lPay6Ibyj1sEPTr50bQiLwiErY
	 JiYgeT5suJeJnrbV8fW+DcrsbfHf+4bvUyASEJ7P/hm5Bkq3i3XJDbopnFLcA6Cr7XXt2
	 s68K3TJd5k99V0BqpT1FE1XjpkvbjGMhEThEIerFXfr8SqUJn3BNloX8Ql3OtfGW+RYYf
	 Cm1fhLgzmUs7lj4/cFDLnWwEjTJdBKdPnWrpP855ZiPhH5CTzKN2N/lQknBWG0fIN6mf9
	 Bqny3J1JdMH14USljIeMm8UZ/0rwApUYZnm3ZWRx/Ce9mQHZyjAYKwUhiJUlJA3hgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
	b=AYhBu+dNQ/GaHoaCoYwAdJUtB98jVtJ37i3BS3sJqJpxGr4CwPM8ve6lxp1q/VQhLlD7
	 sHdwXCCWH2qDCN4LeBwM6GQeWpLWIZMOrHjUWsMlLiH+SVqDdVqRv7P0KA91q6a70o24v
	 IrbE75I6edtWlFE85adTO63QdCIbHCHiXNIqC/jUBF5x0jOpgDhYtXbnTUDb0mm8A47ua
	 rZSJdfEFQPqnOfOd9XeWHUTK1tw+Hnhk86ji+VVn9Av2CMgOTTvwYshZkoN39MyJEQAFx
	 X2rUplg7TLsS0nLsfDjVbNDP1rt0cMuh4UhsnxBCySK+5bOwRvgdNewrKs03Gt1t3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqWbDprV;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9CB606A6A4
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9CB606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KqWbDprV
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso218381b3a.2
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914749; x=1798519549; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
        b=KqWbDprVZ9v/naO6TcEcebG65z1DH61SDmvE8k5Fwuc9NUiT4hfh6e8Tvbwz9ODpqn
         4FOfJvSjFa1kgIK13Glaz6tgDMzolBbOkO6bJuYwe2oKsfuDxF98BxFc2GoVfQ/Fui3f
         H+zXCr8HhfC6YddGnr/WqhdFEeypCSItuR3zNnm2SsRe8qfzevjAI+1waDZShg7D2Hnv
         84DQQTNqnmcnOVkoCJijYqF3Ip+569M98jdOrHUKwjhctlHdwwAdvUcFjV6JbDyK5p6K
         W6UnT/tUJh1/qeyofRlL9WBg2zkdReB3UPLy2fDFss7fGLMdoxLQfMxZsKRIy4fhTygv
         UYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914749; x=1798519549;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBxZErY801asZNVm45qdV5Oe2br6xlDKskQpSaOV1no=;
        b=qmGOSCfW0/GCizLDihy+0Lj+auud4bLmb8szG3aUnCC1kEEQbqeE3btzPdTLZeUlLm
         KtFjzgRePhhzifo5aWAv0/FUJD7nChCw04dGYgZ4kW6kudkkEK19k1vS/yTI65JnuCfk
         2Op3bLtyxHjsO+okRmua/iT8jGqMHzUh3lWJa89ovPfjNequUYU6Fade8wp5q0tJNPzi
         Lw4r7zxH6xLAgh8LGfF9P6/yjluj9jvPRD3DAg0UYniSZxkB5mITIJTJFYRG3Euf6irU
         gIDIdE72WUE8RR+K60I/0jiuFFgZTJTkqWIRSFIOnmfif6Lw8zQ6mxlaxtSuM2pIIRl6
         Cyng==
X-Forwarded-Encrypted: i=1; AL+hErFNhYAvjsV4qXf3Dc2p1RRF2X96I0DpNUWIvYW21ZDsSSga+jhR+hnGMLPFNjCI/XM1dBp0MGCSItc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBIVZgfJTmRRPX++hTMH1MB/SmdT/bS0NmsHccdGQ84H5CnHB8
	BVJocyRzE8EDQjJyrGYQEgjapK4pJmsY1MZiGDOUD23MukBYlc+NZTOR7BmqeU94SxLaWeGaqGH
	c4D8PVcKVW3hhHwNn8417JPyywUw6WytSbw==
X-Received: from pfbgq48.prod.google.com ([2002:a05:6a00:3bf0:b0:8f2:36e2:f6d7])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3d55:b0:8e0:467b:9b2c with SMTP id d2e1a72fcca58-8f274c64b72mr700689b3a.16.1797914748947;
 Mon, 21 Dec 2026 20:45:48 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:46 +0000
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <bc7e631b38943f7f4f693c72fb82e74d146e1675.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 5/6] PCI/PM: Skip restoring config state after failed power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_pm_power_up_and_verify_state() ignores pci_power_up() failures, so
pci_pm_default_resume_early() and pci_pm_thaw_noirq() still call
pci_restore_state() on devices that failed to reach D0 (PMCSR 0xffff or
D3hot->D0 timeout). Because the device is not marked disconnected, those
config and MSI-X MMIO accesses hit the unresponsive hardware.

Return an error from pci_pm_power_up_and_verify_state() when power-up
fails or current_state ends up in PCI_D3cold (including !pm_cap devices
left non-D0 by the platform). On failure, clear state_saved and skip
pci_restore_state() and pci_pme_restore().

Fixes: db288c9c5f9d ("PCI / PM: restore the original behavior of pci_set_power_state()")
Fixes: 5839ee7389e8 ("PCI / PM: Force devices to D0 in pci_pm_thaw_noirq()")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci-driver.c | 12 +++++++++---
 drivers/pci/pci.c        | 13 +++++++++++--
 drivers/pci/pci.h        |  2 +-
 3 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
index 7efe808cdf0c..5290ea09e365 100644
--- a/drivers/pci/pci-driver.c
+++ b/drivers/pci/pci-driver.c
@@ -611,7 +611,11 @@ static void pci_pm_default_resume(struct pci_dev *pci_dev)
 
 static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
 {
-	pci_pm_power_up_and_verify_state(pci_dev);
+	if (pci_pm_power_up_and_verify_state(pci_dev)) {
+		pci_dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_state(pci_dev);
 	pci_pme_restore(pci_dev);
 }
@@ -1181,8 +1185,10 @@ static int pci_pm_thaw_noirq(struct device *dev)
 	 * in case the driver's "freeze" callbacks put it into a low-power
 	 * state.
 	 */
-	pci_pm_power_up_and_verify_state(pci_dev);
-	pci_restore_state(pci_dev);
+	if (pci_pm_power_up_and_verify_state(pci_dev))
+		pci_dev->state_saved = false;
+	else
+		pci_restore_state(pci_dev);
 
 	if (pci_has_legacy_pm_support(pci_dev))
 		return 0;
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index e063fc88872e..fbdab874a808 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3187,10 +3187,19 @@ void pci_d3cold_disable(struct pci_dev *dev)
 }
 EXPORT_SYMBOL_GPL(pci_d3cold_disable);
 
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
+int pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev)
 {
-	pci_power_up(pci_dev);
+	int ret;
+
+	ret = pci_power_up(pci_dev);
+	if (ret < 0)
+		return pci_dev->current_state == PCI_D0 ? 0 : ret;
+
 	pci_update_current_state(pci_dev, PCI_D0);
+	if (pci_dev->current_state == PCI_D3cold)
+		return -EIO;
+
+	return 0;
 }
 
 /**
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 9336730dee91..adf23440d36a 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -290,7 +290,7 @@ void pci_dev_adjust_pme(struct pci_dev *dev);
 void pci_dev_complete_resume(struct pci_dev *pci_dev);
 void pci_config_pm_runtime_get(struct pci_dev *dev);
 void pci_config_pm_runtime_put(struct pci_dev *dev);
-void pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
+int pci_pm_power_up_and_verify_state(struct pci_dev *pci_dev);
 void pci_pm_init(struct pci_dev *dev);
 void pci_ea_init(struct pci_dev *dev);
 bool pci_ea_fixed_busnrs(struct pci_dev *dev, u8 *sec, u8 *sub);
-- 
2.98.0.rc2.307.g244b56dba8-goog

