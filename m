Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914749;
	b=g+HaiBcNJ/PDdLISistaspqvayETATrlXJ+ps6mBQ4uad86yVCs516pIUL887H9ackpc
	 TAXo7wlJtTCHr45zGHb1pBl0Sik+/LhipRRZdDCQnk2qRqyOuA2QFiRbWDdcfRBi4Ice7
	 1UYOCFEJArYeDDQWy7LiOVf98VHULs55CMyGPLhamypikZty7vIlgympXdkPOVJF706jK
	 YR9AeMCeTxRVpU5TDWI2RlKPYW0sn1Xp+hiijaOHR5XwVDSCPswhoKYz9keH/X0Q6C01u
	 O7kZgpg1bzvToo2DLKMPeMRfnNVXxLjU0+Susi/gqCHEdJi9i3igsmpSLaJI7cPZc2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
	b=ndR/fn5gKczUWwPx5dqIXDhUHiwiHQf3Z96mwe6cOq00wW/nL6a9pFZfxKk5+aXStKM7
	 ldPamJdccSXkMU2K+pzJiWqQhY31FyglBQSmtSrx6ZVjHmDPhZc30BUA/78mcaUCSXI0n
	 sQ6ncRmp/g0cJMjjUyl2NZjV0R5p2HQYe+EL81JSATXB9Bn9kkHWysI3ZSGvN9T7/hqzO
	 uls6jW9m9zpRANvmU5B0U3fCcJoBrsWzpcatuAkJguGbfIU0FrkLTv2sp9PEJdw3NHsF7
	 qj76RCXJKLz0/km0nwAx1h8n+0+zvALENo84G/6C6i2qI0+NkQuxu6OjTlRVBPDDSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNa0Mn+W;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8C4606A686
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 04:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8C4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNa0Mn+W
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso580094b3a.1
        for <linux-pci@vger.kernel.org>; Mon, 21 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914748; x=1798519548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
        b=bNa0Mn+WUawdxN0+7vfcjFRGn0k3SN2m4lcIQ+fHS9M/1TS545UReqyvWe9qh8Y6sk
         ZwjYwKHT/RjIKcUG/h3XUb4GMyTd36zO447YBnPeAXZPWjbqo7z9MTQxeZcUQtcybaSh
         JXi46H+6t48W8nXZYsOFNLWB0gNRfsdgeIM1yMpbfjToJYqEA2lcoXgc/LWFYTz7h1zp
         pb+91bmQSq9Gxowk/ZkqZRzYP30YVesUN9w9GwkJO0f8cIXWq5CNMPR6BcArbRWymOu3
         JtnlB8EVyLI4u0OVR/YlBMBCmO3h+IcQfBSf7SAGx5Y1PZG0bbi5ivhuG7l5ruzvYlH+
         AveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914748; x=1798519548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aogIq8d8AJkKPz0rN5u/R/FsyWRG3xqhI5vtI95N32I=;
        b=FDwIgQZcVoXVdz5RkOQz8MAA2JHX52BS7fQ/XEd72RAZNmEjGIR8jGlfeI3GJ8DWQG
         MelxxjG300HSQZnh/gs659uLh85YNkwwITzo85baCGkVIgSay8799AoSAQZ4CYfRoyv2
         ls/OdDD0S9CkCiNYvFzgqsgXIZI6vtOvEYQesLvk40FnAAWftk8eA7wSEovf+ZaJ5R4e
         mFem3cfm2hRTdckt5qK+rZ//MqUR3TyWlRHsRFDyxqnZPHiAK5QYqdILaTm316LSO4YC
         CsWmXxB2X42drWKXqPvIdgyPFEU2PY+AC4w1zIS5UYpRHZUm8aOEQ3bCD6dKmYeAfc9f
         eh5w==
X-Forwarded-Encrypted: i=1; AL+hErE20kZYdYO3sloI9v7F5li9FAdDlJEyfO3h1yfgkBp9FWPEBN6ywC8baFfzVaBQLBCGlg9HSBfUPRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVc/KADl3LwBM5lDtwA+CVylSyi3rQDEvgAWbclB/UBRuwv3OJ
	aUKoYpO7LAUYBlXQb5kPLQ9ItPcDGF9qpGgvLj+nkf4q3dUKGDAn/4gtXZf9RmJDwOUCdv+cHcL
	NbmJTWCozrkEY2ROHT6E60AotqqDWKRd/gg==
X-Received: from pfog24.prod.google.com ([2002:aa7:8758:0:b0:8f2:2bfb:dcc0])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:92a7:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f274e39953mr758252b3a.54.1797914748231;
 Mon, 21 Dec 2026 20:45:48 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:45 +0000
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
Message-ID: <6acbbd42e2fcb4034ed57dd75bb0d889e465c360.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 4/6] PCI/PM: Check for disconnect before platform power-up
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In pci_power_up(), pci_dev_is_disconnected() is checked after
platform_pci_set_power_state() and after the !dev->pm_cap early return.
Disconnected devices therefore still trigger platform power-up, and
disconnected devices without PM capability leave current_state from the
platform instead of PCI_D3cold.

Move the pci_dev_is_disconnected() check to the top of pci_power_up().

Fixes: 299fad413367 ("PCI/PM: Skip resuming to D0 if device is disconnected")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 0960ae1a7e47..e063fc88872e 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1311,6 +1311,11 @@ int pci_power_up(struct pci_dev *dev)
 	u16 pmcsr;
 	int ret;
 
+	if (pci_dev_is_disconnected(dev)) {
+		dev->current_state = PCI_D3cold;
+		return -EIO;
+	}
+
 	/*
 	 * When setting power state to D0, platform_pci_set_power_state()
 	 * ensures main power is on.  If it puts the device in D0, it also
@@ -1333,11 +1338,6 @@ int pci_power_up(struct pci_dev *dev)
 		return -EIO;
 	}
 
-	if (pci_dev_is_disconnected(dev)) {
-		dev->current_state = PCI_D3cold;
-		return -EIO;
-	}
-
 	pci_read_config_word(dev, dev->pm_cap + PCI_PM_CTRL, &pmcsr);
 	if (PCI_POSSIBLE_ERROR(pmcsr)) {
 		pci_err(dev, "Unable to change power state from %s to D0, device inaccessible\n",
-- 
2.98.0.rc2.307.g244b56dba8-goog

