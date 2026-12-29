Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508979;
	b=d4pkcEYw9/P+rafXS+870PmlJi8Jyv02W1tZJmxeQHl8+vFIAmaIv76bfN+WzstPQkfJ
	 abFFh6U31T9H2wKFvPXPo5j7pnKj850Psr/HmWrB24PpJOe2iSQCvKBxq+DK9b+uT5E12
	 ofCFcXgU1qMgtgs0Z5FUuQ/j6qqo75rUYN9ebcWpzakVUzPaXYS/GwL4NMmTCfWAkB5lZ
	 EglH4sYPVc7BJ1RtQehuiEUy6MYrdEOvLVPZhbPHfzZ+PIWZcrdb+52U3KRjXjHSBZaat
	 Lng8PkflepzSP93/t9GTT0foGkdVhx1/PDOtcSouE8beGp/Dz5rOacKV9Hvl78+Nvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
	b=ULeKQtZfrKw272Q207veyk6RM5FZDfRTQ2wNF1+Ts8w4S5JmgWJ5/gfg9ljv4KpT4ySJ
	 oI9xGn2jBZgsxa6kjdsALT6LhvYtbtgXFny2rwGonuAUbCzoWAotx0Zu0piRV48djyXle
	 lCPNCObr49IdkJ9Ks02TukfdSmTA6Xn8QQ1fdXwx4lxKTnQVTCCle9k7LTBREudfAZZar
	 8C7M6vCSgBP2HHG94jILisUwXujmyc3EOl/fcgd05V6imWGMxyUu33D0y8zdK2xocQSxi
	 ip6/xpiGlpHnxGHJkp16oDvbtoWL6MuOnDGsaj7Y/V5apqr1jFBNjk1LWJ1eB4G7ZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kpWXspWp;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32629606A6A9
	for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 01:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32629606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kpWXspWp
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso4751415a91.0
        for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 17:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508979; x=1799113779; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
        b=kpWXspWpH3X0Cxwf0HUo75uh51jtIogi4oebAp47VsN8LGNUS0JkhJOg3kr4KWGnJf
         Rjiq/4wEuakzZRGznMBmssL2M6jrndc5TDWPmOdf2PMwc9XgHZPB7uPViVChBlAUUo2L
         15ECs6Vhq7YeN41iSaFfzbPvF/KhlizZEoxNAfaoQpSxeNZtEyml2qtVDStto1wwlyuB
         qKanoAMWhX+sSnx0VfzBeXMZyV5FdgNmMNpCjnlNX7mp7NpJKY5pbMt6HRQq+JjraJ73
         tyBv41b039nggQ/BOTPuC5OU8XHvObfBi4JSpjJLkHcGDTfpqnlMmPkRmuNl362zpHRi
         e3xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508979; x=1799113779;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thoi+nhZMsYfgUSIaSehzZODjWI33OGVcgQp4oaKwoQ=;
        b=nVDitbIwk0ng9GY0cggWabDnM7uoX9CiF5d4qNSJoKBqRB1PWl2GqvYBeWkKgCqwXD
         4JKn/FG10pNrz61uEPSCvQb2OqMz5nJo+rMgYUWPRRMpD6+xozPAnZebZckrUKI+Fx4U
         ULo8rlMFLP0Ks5h/KJl3Q1P+/p3FcKNLscrYROJKlzXQA5IbXiXnVaV2GJPbddKHE8Iy
         P8bNfmLFRP9j5Dm9nwlENHBVLD/xOLmRIzYeijSsoYG1feazgFwwGEGwQZfpP9kolpZW
         37ePsZfONUan35foOhC7Gf25ARf809OzGzAPyuk1/o0GtRIGQz+Ecj1VG0JN99k0JxX6
         cmvw==
X-Forwarded-Encrypted: i=1; AL+hErEjz5vT5EoiUVbcsruzU4Tlxv0a7ifiDS1K33+j/vFCBHmqowoY27ueN1TC7MWHtnADHq6U3gBpEKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ufVr6oFSF3J4rWpwmNJLpG3H7KQAiX8XmdQPo2LRXzkL5iu4
	3DTsFCmNsP6K6F8pXQ/ERnH6ZfH3CbNgsMZjhaRl8ARW6fBtUY/+gUY7X524znyWZka8BdRw4tj
	4hVkdSLXhwcbjdgK/vzQJUJM58cmisB9A3g==
X-Received: from pjbch17.prod.google.com ([2002:a17:90a:f411:b0:3bb:74fc:5527])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1c09:b0:3b9:744d:1f5a with SMTP id 98e67ed59e1d1-3bbbb8dde74mr16343395a91.50.1798508978431;
 Mon, 28 Dec 2026 17:49:38 -0800 (PST)
Date: Tue, 29 Dec 2026 01:49:36 +0000
In-Reply-To: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229014932.353734-5-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229014932.353734-8-rathodpriyank@google.com>
Subject: [PATCH 3/3] PCI: Restore bridge windows and clear bus on registration failure
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_register_host_bridge() moves bridge->windows onto a stack-local list
before calling device_add(&bridge->dev) and device_register(&bus->dev).
If either call fails, the error path never restores the entries back to
bridge->windows, leaking every resource_entry and preventing callers from
releasing or unmapping those windows.  It also leaves bridge->bus pointing
to the freed struct pci_bus.

Splice any entries remaining on the local list back to bridge->windows,
clear bridge->bus in the error path, and document this in the
pci_register_host_bridge() kernel-doc.  Because the preceding commit
updated ACPI to reclaim bridge->windows before freeing the host bridge,
no caller frees window entries that remain linked in iomem_resource or
ioport_resource.

Fixes: 37d6a0a6f470 ("PCI: Add pci_register_host_bridge() interface")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/probe.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 8d1bfc835a8b..1721a9481e9e 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1013,8 +1013,9 @@ static bool pci_preserve_config(struct pci_host_bridge *host_bridge)
  *
  * Return: 0 on success, with @bridge->bus pointing to the root bus.  On
  * failure, a negative error code (e.g. -EEXIST if the bus number is already
- * in use in the domain); @bridge is not registered and can be released as
- * usual with pci_free_host_bridge().
+ * in use in the domain); @bridge is not registered, @bridge->bus is NULL,
+ * @bridge->windows is preserved, and @bridge can be released as usual with
+ * pci_free_host_bridge().
  */
 int pci_register_host_bridge(struct pci_host_bridge *bridge)
 {
@@ -1174,10 +1175,12 @@ int pci_register_host_bridge(struct pci_host_bridge *bridge)
 unregister:
 	device_del(&bridge->dev);
 free:
+	list_splice_init(&resources, &bridge->windows);
 #ifdef CONFIG_PCI_DOMAINS_GENERIC
 	if (bridge->domain_nr == PCI_DOMAIN_NR_NOT_SET)
 		pci_bus_release_domain_nr(parent, bus->domain_nr);
 #endif
+	bridge->bus = NULL;
 	if (bus_registered)
 		put_device(&bus->dev);
 	else
-- 
2.98.0.rc2.307.g244b56dba8-goog

