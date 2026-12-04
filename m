Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381280;
	b=ODW+n2QO/+IzuItB/olBQVxOzpjdLRdyoTfgJ5XAyab8qPWJn7zt94hbDjVK5sQyuFeH
	 RHv01MDWYoRY+Gp/aDYbK850Thg1UKT41i680qvZh0+D2Zr0iUnEyxoG0jd94PPKUZdAe
	 4CnWbPcG5Ct2VK+bL+M9uzHDusy00cExakKDT5473eTot3Tum67fRhOviAqReOmPZnibW
	 QN1B/cD8IukGIkn03sTxojh1YVZ31kZAdN84USRLZ0X9S9rD0F+kP1CPvuuvlXLZsJzKh
	 LJDYJdcxIDZ0dD1G3FxQVfu+TCpKEDsuNVCH/94+2aVVkziDB+8fPVwHJZNR9/ra9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=qef27PcZJvP2u5KzAap3qmnKPOxORTxDlOEWZW9v6jA=;
	b=PGFX1nALnj6JTogbSBe7f3YKPF93g7TQo24khP3ZHO3iUYksV5s99uZ3gyoBBB+oTGav
	 dc+g/8fFCUEvINq0AsADATxssWvqlGY/LQX/C0k2vsfJtSbx4D5VD/zHfnELjNFa7g1Ly
	 EKeB+5qwXrvFFJAsH9wQobqRymMn84lwYiDqZ3RDa/3iuEryIZ9gZr1qwKzmmNJ775ywV
	 TtvmQHIJHSaUoEySb5bKma2G9cLDMLI4GujGUz5GxUQqAY+N8GbJyTn6m/MvmXdYNYSuu
	 0wYTAVuf3ULzs36tD7klLNpYnhmXa96eKYRUgymnnYhbfIm3GgIj4ldrOMBnm/KY8YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=loay4Lcx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52689606A698
	for <linux-pci@vger.kernel.org>; Fri,  4 Dec 2026 10:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52689606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=loay4Lcx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso7428785e9.0
        for <linux-pci@vger.kernel.org>; Fri, 04 Dec 2026 02:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381279; x=1796986079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qef27PcZJvP2u5KzAap3qmnKPOxORTxDlOEWZW9v6jA=;
        b=loay4LcxqkjGD33foZ1FolY0eRHxB82wZkVJHeusPgkf5uZIVDw6/M028Iuf8GdclT
         JW1FJXawgjtvkhStBpRDabhA9QrSlObmSMwZ5NEdXYcfVGrBziDw0K+F14ps4PyNdbkQ
         Qxkn6VBsE5+0bRmTdahVminqdAY/zMJKOr5eJzvrTmEw1f6HRnIwvy7ZzJmsmksCIwwk
         dyfom2fxKh01DhPdn4QeMkLwrDvrUNBzbzm3HYzx1lta+SxnvGpzKG0B8nlCkVP1nNrR
         SKyvIe0/b/5W7TGFbwb4cYco9iV/oGGPpfKZGaeygKb2zxZSNzM5ZlQWPAI7x8hT4tHW
         oAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381279; x=1796986079;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qef27PcZJvP2u5KzAap3qmnKPOxORTxDlOEWZW9v6jA=;
        b=Ljny64BhqTApF3RTbfuKueZX7LDfprUdAXEVxY/g39V2fglaazKqXLflcBYySq09O0
         asrksSpLipgYK4ljloVWM0n+EQhupSthIk3+mo+OCFJaKzabc55fK5HkWY6AWuKn8PTm
         r7ZcNauQBzoZ7VAa+sdJ/5Cui04TOwYRqAH/G1zNDaBhTLjxb/XiT1dz0QeHtLPobHwm
         AjFGdnw1DNLfTrYK6OlWiD1kub7SBMjiRRdEZRdRfPMMgQqvg+UnGx+6fVkzcQ5uN/hM
         oCw8ETT4TfnK+jfmH+tJ9bsG8+YFrIii4G9ev9yWQ91JALXb3OeIBYU6VLVKMLHMKKL0
         8aKQ==
X-Forwarded-Encrypted: i=1; AL+hErFNLFQAv0+X9STuIu56LIdqXYV82pYHYUyHO20vOZqcYRcTkG5ODXGSblzwECxwSlewtrqyf6/ST1g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dw/wJ5AwAHRNB9SKrh1WETlHaApTSoiukSkPi3+K1PW3mSOWN
	E/OlhT9lVRZ8NsxqAamx5lv25Lp1CRHBp1m7OJlnRjjRrU3bV6wXUUIuztw30p+3HLQ=
X-Gm-Gg: AZFdTZeDWia4aBS4FBvKNeU00YwO1+mW4fLi0474zSHe0r37+U0A+4Jd4GUstzv/mNG
	INJh3Lfp/+LVc+CUrpFrpV4D4WkwSoqGKFowmxwaUG6DwaAOjY5q2Bpa/5mcC8XP73ivq+AvRNh
	lvV5JnDucRkdOtaXW0cEjYzNfTEbswxk29oXuWaTF6TFyBemqgMOpQG8owNUJV98ZTSuUsWbm4E
	4EBhDr9xHGhoRrNhx5+twD8oxbC1ryla1WScCTbHNcXHBcGw7dAOwnglCL+s+WWQ2FeMpDP+qd0
	WY2OrP/pkQUsdm59toBiuEB54sPnHFrRjFxFAwvZvlq2Rkc0u0GOqsCjjugkxtOt8VFaQU44o9u
	N3iy2p/vXDxssVksLlLPumFfKueM0SWYRPdrM/b5AAkQwFbreUX9NkJ/Gv/Vo48C/euusisAs5r
	fZlcYYUHfLaarVax+x5GCbeucbZ8XPox+KipcrpFNpvwI0Ou1B7WOIHcKQR2ayz/We++XbZP9RN
	uJXLGCMSGSTVm5wGNTBXh/A1t1TXOEI8yXzo/kglg9Mi2ZYC48kqlWS7gfXMoA/t+DxfjZe3Hsy
	jIRSEl1AmcKLbr7rHe27y7bFPT/er4iImx2DNyNKS3eUYFk39llmP0tBUHGZLUZZuf0o8iojVi2
	TBqI74uEoSojNnTo3
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr28950545e9.26.1796381278744;
        Fri, 04 Dec 2026 02:47:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbea2aa993sm38966165e9.2.2026.12.04.02.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:58 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Alex Williamson <alex@shazbot.org>,
	linux-pci@vger.kernel.org
Subject: [PATCH v3 06/11] PCI: Allow untainted driver_override for PCI stub drivers
Date: Fri,  4 Dec 2026 11:47:24 +0100
Message-ID:  <b17ab3a3cb5b80d55101a36bacc0ca81dbb28cf5.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1825; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=wwIpBnH7/FMxoJQKQ1ykQkA4R4DlpUTvstfOyp8UPc0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEppFq3kBMn5eB4QDEz+/cRs7oiZu8Z7uNP9IK 1CwyAeanayJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaRQAKCRCPgPtYfRL+ TkUIB/9EWnNDqr0ePNh9nClhjbAqoOTbe4b2czQgsFGiGSBm9V9Oggud/fpvQZHHzbxhwpP/cSl +OF3fQc6TVCWABUV+JEOhOeQ/luJYQQdCigig3RUXo0OTcqXj75l6TQBssr404Im0w0HmPd9HRO T6qtfOI+P04W+cNqCXUOwRKqaeauBuhORVDBKBaVmCkrSjHrNA78HPoXdFphc3ZiNE4fXJcOJQc 6AmA2aZkbI0Q9XY0W9n1qT9Fp+89EknM1rx5bBRZiichpvafsKrEcVauco7hWO2ZR2pmps2PLf2 1fAd0ec7jD3CBSy31XvqZY/zmJv4arW1frJ3JfSa9sr7xhyb
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Alex Williamson <alex@shazbot.org>

As the name suggests, the pci-stub driver is only a stub, it performs
no hardware access and is typically used only to prevent other drivers
from binding to the device.

Similarly, pci-pf-stub only interacts with devices through the SR-IOV
capability, and may be used to create VFs on any PF that otherwise does
not require a PF driver.

Both of these are often used with driver_override, as this is our
standard, non-racy mechanism for associating a driver to a device.
With the introduction of support_driver_override in driver core, this
use case needs to be explicitly flagged as safe or else the bind will
be denied or taint the kernel.  Declare these drivers as safe for use
with driver_override.

Signed-off-by: Alex Williamson <alex@shazbot.org>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pci/pci-pf-stub.c | 1 +
 drivers/pci/pci-stub.c    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/pci/pci-pf-stub.c b/drivers/pci/pci-pf-stub.c
index da4db4928907..328fb4a57092 100644
--- a/drivers/pci/pci-pf-stub.c
+++ b/drivers/pci/pci-pf-stub.c
@@ -36,6 +36,7 @@ static struct pci_driver pf_stub_driver = {
 	.id_table		= pci_pf_stub_whitelist,
 	.probe			= pci_pf_stub_probe,
 	.sriov_configure	= pci_sriov_configure_simple,
+	.driver.support_driver_override = true,
 };
 module_pci_driver(pf_stub_driver);
 
diff --git a/drivers/pci/pci-stub.c b/drivers/pci/pci-stub.c
index 9bc478df4e8f..acbd43c17adc 100644
--- a/drivers/pci/pci-stub.c
+++ b/drivers/pci/pci-stub.c
@@ -37,6 +37,7 @@ static struct pci_driver stub_driver = {
 	.id_table	= NULL,	/* only dynamic id's */
 	.probe		= pci_stub_probe,
 	.driver_managed_dma = true,
+	.driver.support_driver_override = true,
 };
 
 static int __init pci_stub_init(void)
-- 
2.47.3

