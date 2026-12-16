Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445593;
	b=nrONsQ0QDl0ZtM/dSA2t4CzwcXgywey+flMvJ5zpMVGWjEcjipb6YfrPLQuqcrio+AP+
	 4XazPt1CoGL0BKTCA3wxU1HBmpcj/8cxlMOkGVPs5kbaA/nVf++EZN6wVYyc2sPXckxRl
	 MELJ0PEoBA/KPWvZ0QeUrbnR7jnZwsuvZKIQo8ctnpO+UJMrRD47phc4jfEVwmJGKRb8u
	 B7NGWoatTmHkCxr7wrdXRZJvk/Dg040PSZq8J/v4bYFIiKrvitp+l9K6GaEEN9BD0Cnt9
	 PLy48yxCfV/e2xtAha+dQqaXNrKETcVbVmuhE4CdwFx5uP+3fsLSJvOBhunp6hHW5UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
	b=kwvjNuZHkKb/I4rLeMiGEagMBv2iCHIozAhZfIZfRm1IXd8MAYIDGwt58FNQX7N0rM0T
	 Jj+Ue54+H14+MHP7uqft5AH+FZjw09bP6S7GgNIgTGTA+cUAA8SQa/9gHBtp+2EXUQ5Sr
	 c3a4KrNhLY2RqUmk2E+ab78AoVSYLuL88KT3WH8JLKYxCaAZdRzFjIQ88vzWGvoaUX/sy
	 ESjShokxAJJmZEzkHOnLQBd8JznZCvG8vx0T8Wk/rAVf+DaPyyFoDrfh+nu/uoa5mP9Cl
	 j6mVC0oB0uC60fixBka8I4IYfbusQ4l70UbIWk9+iCXxXvmmqj6mbloIUQCSJ0CwJaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gApGMU8P;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012BC606A322
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 18:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gApGMU8P
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso1287542a12.3
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 10:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445592; x=1798050392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
        b=gApGMU8P22UqPr4sbs7RlyBUj59SW4oWE4Uf/osDzzSOk9U1YGnpblbRnyQFAbh/Nd
         EnenYY2s2SWTS86ZmwXLdGKYsGV0G8SnZwYmXhPNg2Q6cKl4NbzkIJqRrjsQ/Rf/9JIH
         /2ZXwwKEnQSD6v/QFf/2UIt+7LyM4Qtftlvm6PgFnejLdOkWxRtdNtTbI4/t77s3DRf2
         R4X1oTCOJOI0fc5QMaNyKXBpkwB92Jo01QKz/XpL1SCXq7TtW/Bf3foDQ3Z+2zfSSr/M
         dWa2m2rfjPhEa0wlzX4Hpql/pXsmMuoIkDb290Gc6axI8c+eLsk0plozi2Ekm2r32gs8
         zy5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445592; x=1798050392;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
        b=OEmgWhYJTjDQWhr34h3O94gHd6ZhHkwbFGCs29UUT3Ro8CYSXb2pIi+lPVj8Bfdoyx
         7OsYEP6dHONLITEsoRKJ8mYELRnIAAtfU/Cn3JjqWFIiYFJWpkBROOcCyB1ZvDV3qMhT
         ykiJWHGsKYe+fA+61jEEvNrt/XSNoUed3JqvPNps0rMUn0gbH2/bd6jtX8Ho24qjcKno
         8M2YD0Ix0Wf6PZ4p9aCcprvkNlLRKM8BdNQZMijiGNEjqZ2wND2hb/xEgmiI5KmzBiY4
         /BtGjS77G2HAaFqQkrNqrU0uGE3D282urDZDWMWz0Z2z6pHRsxZXdoVT56zSccTXWpnD
         qExw==
X-Forwarded-Encrypted: i=1; AL+hErGVd6WIh8OmkjwKYe8qj52RYgSlasNBkvgvUMUCi9nfb8UVE4+6OHt7SMA2yjRCYdHrrjHxO6WdJAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy8+D3iUFMFFiWsuTgdqVdE5P+BwrJGqmUR/p3xV+2gRFrOHYF
	elATVO+DG7NAVl0nGog+mkWgdBLNmTpAifjfXMdQCwPWk437ytHIMG679yWwoB91t7ScrxMI2g6
	x/5Df6jzWdLeBQe4p6vx0diwDUpZsWJgvJA==
X-Received: from pgbm20-n2.prod.google.com ([2002:a05:6a02:6194:20b0:ce1:be20:ccb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8b08:b0:423:52d:9e9e with SMTP id adf61e73a8af0-4282db25a91mr3735664637.9.1797445592154;
 Wed, 16 Dec 2026 10:26:32 -0800 (PST)
Date: Wed, 16 Dec 2026 18:26:31 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216182630.3258667-2-rathodpriyank@google.com>
Subject: [PATCH v2] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
whether the TLP log was captured in Flit mode.  A Root Port may have no
subordinate bus, e.g. when bus number allocation failed during
enumeration, in which case an RP PIO error dereferences a NULL pointer.

- Skip reading and printing the RP PIO TLP log when pdev->subordinate is
  NULL and jump to clear_status so PCI_EXP_DPC_RP_PIO_STATUS is still
  cleared.

Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- Skip reading and printing the RP PIO TLP log silently when
  pdev->subordinate is NULL instead of assuming non-Flit mode, per
  Lukas Wunner and Ilpo Jarvinen.
- Link to v1: https://lore.kernel.org/linux-pci/20261216040921.1060098-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..6fe4ba6d8ade 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -205,7 +205,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 				first_error == i ? " (First)" : "");
 	}
 
-	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
+	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
+	    !pdev->subordinate)
 		goto clear_status;
 	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
 			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
