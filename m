Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564993;
	b=wGaqbh9RImpSFbpkFAgXsYWZXV4MY3yk5UsWPPdyw+t8oEG4Ng1fQ0bYKnZN5ZmvY36K
	 MsS6WetIcDyq9KZ7RzizV+tAo4XJmerj68rEt2Jb54dy4KTecF8wF9b7b+foZH7GR1w04
	 LP0PUfRwlxKoBydAyp7ICZb57SUy/RJuK2BqzMtz76DfnmudGsEyt4NDS4Do1wRp6vRi4
	 fwWhvXu7u6zWXqxDHQbpNH9+7grm2QnDu0s87+39J6exCM7+cOvLyeZRd5nMYGv1e6rf4
	 +M+DasLnOqRPIZNmudgvn4u1GTi6FKHwKqaEoGt29WI2xdKltxSaE8m3fAnl7s9vYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
	b=loOnJV5+QIjpkMQZZ3N3bsxpaBJ1KBmPhqFn0tWE4cNbhiURReb7hRDuriC0nIbvDgkF
	 XbygNDxgbuS/VbgwLBcZS7x1qZXu1cuNi7LZGGidHSiZhBPSG7qNin42Ek83K5SB+9+sw
	 MJ2fuIUky7jwOAAEijuxq0a+jKHwOfWzjWyQA0XGtbtxUkbS6DA9MPvkk3m/XmdHSrSMn
	 8o1NyxnKbbnQrVK0wdrkoSeg1Npg31W7rzA0hIBbZrg8KJgGJffe/1c+iPB9xKab1NmuK
	 KB1ZISLizfb5IPCiaXxp5YXH5ShN/PDSJ1hZQJfAULkbIU6W5+P6CDNLYDqwMkrZwAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e6FhDHHA;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DD5606A337
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DD5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e6FhDHHA
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so14860275ad.1
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564992; x=1798169792; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
        b=e6FhDHHAliccQ3NuwUnXUOV7w9dVzUDJewVjQdk0MHK0EiHTh/1OhHmzJlxXrngIOJ
         BqEkISC+F0UrsjzW0NQcdQlTyLXY7l96yhuhx3efwcTfUp9714LdhmQ015HzLZYEw7az
         WIPyj65NStZqAcDMSDiCqv2cPwX8qOR2wEgQ1o75+T+ZLRpDTrozAjIGdsiKcp/iUUhm
         w4BxwSJLJfbXQ7MPT2oLeGa+yxcQKvI8+agm2VXmKeGp7BFPMDzfki7TlxAK3m/Tkv3k
         NU9PeAEo/68m8aX9QsL9mxoNh2OBDx4oO48ZAMKcKFefazP2HTWuRNkWuEy7iR1DDD4m
         S35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564992; x=1798169792;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2K30+oLnYAfOp7tfZRAd22+9AkDq6mbv8ddnQ7p7CCU=;
        b=IUwbRdw4fKovVCDdEwwca7z+f1rADEMJuKxyXfgz2lqQCvYg+Xcjh8Sr+8d4uR73lR
         zwd/B0CjzJKVH+W44H8mddeO/GIAGHYq3RuoJUAUO4GIhRsRghIQKqIgjNhdOOVdaaeb
         a0ukzNxIe4VONZToRuDVocFC7Gw7TRMJLq+LiGfhl/g153t30byoGgqsKZsWaBhaRduN
         UITK/r3QgeX77KboGNG2ut1dHPYA7EOLKUUqcRGBtYexeMre3sRVUjIo1ejFOKuDhwGk
         0cQtymErXyu3Ikxfb8+E41IGi1t8NHgWaKotxHWRZ3/v5+vytSyciZFKvtSechiqdgeT
         x6iQ==
X-Forwarded-Encrypted: i=1; AL+hErETPFKcDuTg7ttouFL1NEVw1gBiH///Iel9SW1pH2zW4nRP12dw1YeD9hAl974dDcEFkBCiQDsKqGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5gbKhr7AMYKqCab7eqi3zyb/dN9xzrjWUeIYKKsSGqR6WZz9N
	6hahZ+rJW8M0yyrGzirCtz/NjNRhdqIu1u8zttADaTNsYw/zNrhrLBDgUEC9/EmDAAQ1ZqOYQEG
	nTY6qRXSzsgWeyLeZB/f3fQv8PR3HYgU9ug==
X-Received: from plhs18.prod.google.com ([2002:a17:903:3212:b0:2ef:f76f:c4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d2cb:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f56b5383e2mr8094885ad.16.1797564991546;
 Thu, 17 Dec 2026 19:36:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:27 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-3-rathodpriyank@google.com>
Subject: [PATCH 2/4] PCI: Return -ETIMEDOUT from pci_bus_error_reset() on
 failed reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_bus_error_reset() returns -ENOTTY both when no slot or bus reset is
available and when a reset was performed but the devices below the
bridge did not become accessible again, because
pci_bridge_wait_for_secondary_bus() and pci_dev_wait() report a timeout
as -ENOTTY.  Error recovery cannot tell "reset not attempted" from
"reset attempted and failed".

- Track whether pci_slot_reset() actually invoked the hotplug driver's
  ->reset_slot() callback and map a resulting -ENOTTY to -ETIMEDOUT.
- Map -ENOTTY from pci_bus_reset() after the Secondary Bus Reset was
  issued to -ETIMEDOUT.
- Document the return values of pci_bus_error_reset().

Probing and pci_dev_reset_slot_function() keep returning -ENOTTY, so
__pci_reset_function_locked() still falls through to the next reset
method.  All current callers of pci_bus_error_reset() treat any non-zero
return as failure, so there is no functional change for them.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..d789ecdf53b8 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4988,21 +4988,30 @@ static int pci_parent_bus_reset(struct pci_dev *dev, bool probe)
 	return pci_bridge_secondary_bus_reset(dev->bus->self);
 }
 
-static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+static int __pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe,
+				    bool *attempted)
 {
 	int rc = -ENOTTY;
 
 	if (!hotplug || !try_module_get(hotplug->owner))
 		return rc;
 
-	if (hotplug->ops->reset_slot)
+	if (hotplug->ops->reset_slot) {
+		if (attempted)
+			*attempted = !probe;
 		rc = hotplug->ops->reset_slot(hotplug, probe);
+	}
 
 	module_put(hotplug->owner);
 
 	return rc;
 }
 
+static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
+{
+	return __pci_reset_hotplug_slot(hotplug, probe, NULL);
+}
+
 static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 {
 	if (dev->subordinate || !dev->slot ||
@@ -5665,6 +5674,7 @@ static void pci_slot_restore_locked(struct pci_slot *slot)
 
 static int pci_slot_reset(struct pci_slot *slot, bool probe)
 {
+	bool attempted = false;
 	int rc;
 
 	if (!slot || !pci_slot_resettable(slot))
@@ -5675,11 +5685,19 @@ static int pci_slot_reset(struct pci_slot *slot, bool probe)
 
 	might_sleep();
 
-	rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+	rc = __pci_reset_hotplug_slot(slot->hotplug, probe, &attempted);
 
 	if (!probe)
 		pci_slot_unlock(slot);
 
+	/*
+	 * -ENOTTY after an attempted reset means the devices did not become
+	 * accessible again.  Report that as a timeout so callers can tell it
+	 * apart from a slot that does not support reset.
+	 */
+	if (attempted && rc == -ENOTTY)
+		rc = -ETIMEDOUT;
+
 	return rc;
 }
 
@@ -5748,7 +5766,8 @@ static int pci_bus_reset(struct pci_bus *bus, bool probe)
 
 	pci_bus_unlock(bus);
 
-	return ret;
+	/* Devices did not become accessible after the reset, see above */
+	return ret == -ENOTTY ? -ETIMEDOUT : ret;
 }
 
 /**
@@ -5829,6 +5848,10 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 /**
  * pci_bus_error_reset - reset the bridge's subordinate bus
  * @bridge: The parent device that connects to the bus to reset
+ *
+ * Return: 0 on success, -ENOTTY if neither a slot nor a bus reset is
+ * available, or another negative error code (e.g. -ETIMEDOUT if devices
+ * did not become accessible again) if a reset was attempted but failed.
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
