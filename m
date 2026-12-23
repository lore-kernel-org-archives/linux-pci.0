Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003599;
	b=qyzJ5RSDPaw80m2uNcQuW/2vqi+ClMyMXQfwlt47VFBzAwDgpgvdKJ/u4TbOh3TJou1m
	 HXyhKZ+JCL1rZrGNZ05B4DvlDVkNOGtbNEIXCNhYyyLI8MGgxFtYUh2XoOoU7KGqzbRo7
	 /4qXpv+zwLZ60OF6N6OzWDt8lrF37Zsk6ZSOLQZS+zWVgpHQl6LPjwllfuNGpPV4hc30t
	 g6/NBaMB4iTigVEi+HM18xuU+k9qrhT2I6AUhx7C2CNiJZHmX7ubeiZQfwhfeU42JzsFZ
	 kHYsgWagX75bWoWyEg0angD4OA3wKwNXHICEuJNq/wVDb3uLOmxnk5I4+ycZeskFhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
	b=R2kUXtXPI7N3/19SRqJIQdZCtSl+cFjZ3zJkv2nymZafcH05CIvRpQ1mzGOpiHUOWgcN
	 gqrQzPMwcU62h/9OL7v8oZWeCXzLhUjrl8qvxR2SL/AhouOEcXYw2FWG51l6Iunl0NrlK
	 H/5mVUK+Ew/JUx5j+PZMlNQzj4nYCZI8imRRlCdVHQ0V/4lStEJZRcx/XC7sDtvLe5O3k
	 86gXy3874eMnJpqWPmLuwsaA0Ejcl638J1WMxJkRXyzCAFD7i5DSTeP2tU5sD3s9pbuen
	 pEJcJZwOzpymw+U2v6h6YQv+nv3xTVbIPdJHxk1wRXMlt60X/8ZIgF4CYBbM8x0pWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvwn8x9b;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F70606A68C
	for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 05:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F70606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvwn8x9b
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so2080195a91.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 21:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003598; x=1798608398; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
        b=kvwn8x9b+GcaWL9VRVvMzuH0lpOp/DLji+8aEc5ETY5QnZx+cuMbjs7TcVVbs3kChn
         xJjoeBrImU+X7SUz+EGRoUtw+EgDh/Fr4/dZ71zjKWalLwSD9fq0g4iArOoxTW0PHFGp
         0povV+h1uF9Dxg5WDZqgTchM4hee6yvB1YODXRqeGlKt6C7eTvNrJBcpU0tF59uQkSif
         NuqgVd85eYgQPxOBIU2pH30pEpnbPkBCW3u/13uF0HrVIEbSFB9G6Bbltjr4InNPccFI
         Ykzp6CSortH9Nw007HiwPQPKAXksUUhDRGROR/t0xOpbOrJrOdlOhd98BY2JUc4aOgK9
         Jjkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003598; x=1798608398;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
        b=zWpq+kCUu41pmhiR8oe+NaPyMam4OrSs7Mnr8/1Uwp8QeWstMLfLkfBCu2Q80I/dOQ
         rp+lGetIpSWS98rffqgEISwCCoRbQMHUIBLkS8IL4ML6VOiwZoMfJ18BtS9X8acPGATX
         YMTGtXIER0tu7CsnES75lRVnbOt/c4hIY00WbB3rAzc4RUjQvBxbTKM/0AeYBCoQa3VI
         nJR5b7uEg+W17zLIyrxr9nuHzdhdomzV00MPfRG86d7wjkuT6PLDS9tave79Xngb+277
         /xpOeQK3RjXpy9crS95CNf74T9cybKXmXlQpOvKcVDn0W2Y/bgtf5FcJMWeRJfcfIRad
         nxnw==
X-Forwarded-Encrypted: i=1; AL+hErHmrnXFTOxfDIjsM5bpiP1S34cvHd2BlJiAC9aESl/uVKC2NhLTuxzY5EsEZKuqzhqPLvR1A6aOTSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdRzpaJcvIAgKDcCmm9kK7PC8OkXvd5rdxvuNelpJL+R6LmrYo
	h8OBagOcQUBdsoSerKE/iaggyJMsP3WzjFk8wDhgcGhOAcgSqDmLcg7/+UWo/c20wfSSkVgXE8k
	HqV2+CPen60j2U0Mub34DHK6p5hX+o8MivQ==
X-Received: from pfbcz25.prod.google.com ([2002:aa7:9319:0:b0:8e1:650:7daf])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3699338a91.44.1798003597963;
 Tue, 22 Dec 2026 21:26:37 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:35 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <883db091ba66c480216e9de8df01c35a39b79d5d.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 7/7] PCI: Skip restoring saved state of disconnected devices
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When pci_restore_state() is called on an already-disconnected device,
pci_restore_pcix_state() still issues config reads via
pci_find_capability() bus accessors, and pci_restore_pcie_state() still
rewrites the upstream bridge's L1SS and LTR settings.

Return early and clear state_saved when pci_dev_is_disconnected() is
true. Keep pci_channel_io_frozen intact for callers such as
eeh_dev_restore_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 73cd1e03ed04..f1f6ab76863b 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1861,6 +1861,11 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	if (pci_dev_is_disconnected(dev)) {
+		dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

