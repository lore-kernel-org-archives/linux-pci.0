Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905888;
	b=fYWd5Pjw8Jw1Bu0zQDRVNaTsSOzEynSvq9uZrgINZBQT2oYmOy5i1Fn8VEkyIWebmBGq
	 LFLW52OKSbWrTKsla477TCBoZB3v0PVM1C4rlZS/42NNeLWKNHf3BFgXQQv2GD5g54PtD
	 w+EgVZ0p/mQfZcKB3zBGSTVLMANRE7pusm671q3ydryMVltzamDFSJgY++lUMNsidswuX
	 DPrCVHahqrxvuwHsKiLtoLA6iwOqGV8VPuxnF2s06G0M/5goDG74V9qgqXZ7+18aharDE
	 MyHGWIIqBg+pIhzjoAmb6ZGhkjH963TH69knvv2uzoQRS+SJNxkqPDU+bnPXyCiCW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
	b=bFhTMcKnv2Pgs1/Yd/WesdVxz1RX9QeDP8BrP4JP3q+FNglyCH7o8BxHBmhe4VvlN9rA
	 /xt/5ixV9UgqkIXlvOmB075v63/951BL3z+Yzy+mX5fE+U2po29SjN6FL5BL2syt47pGW
	 ItetEUGC8jE0gIi6lnTeM1t4gWEg3o7n5To7nesnRhrvx3O6JpPnNw7MKLeVXNsbUYTvX
	 nRLWPGCnftvUgHMdIhO9/gkOzSSIfEedZnZLCUiIdUWLNVaiYhLIpwgnyj0EebyCD4O9J
	 joVyWScdx1YKkwMXaUdZcULr8Xq/0cJnaynPzMPMgHobawOsq+qbdS0raY19+b9339Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs72mseJ;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C68B606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C68B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs72mseJ
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db89857abso2277693d50.0
        for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905887; x=1797510687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=Rs72mseJUYgpBiNJ83UdZr5rTlEaRKHk76B1xppPIAlqFXN6CmLKlRiObhgbToRndO
         c7gOWMo3WTZ0e4sNHE1+y9NCQRKqvR2ntNBXAR+IfNAPwkAFKCf/6BBiHOe5RwKwlUoP
         i8hcotXjZ0CoMOSnTWXErkOyOSac9H64BOgOKfEIUcG3hr2Vb9/yQx90CegQYDt6i1a8
         rUjeOMqSyG9Nkl9OhYItZRPRR4ItBo/aWG/kXvT1ziRKdSXN62GqEmYESlCM2Jc04Jx2
         gAWPDJzYiS10P1c5ZtBuqGcK1lqAv00U73dQlmCg1Oe9EqQeYDdjjFF3tG/mKK48xysg
         hEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905887; x=1797510687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=lp0Z/fRjAzfTn5nbCLMZnqtFTqyrIn1UDr+1EavRLo/ySp9KXbMP4OD4fnVSFUzQBV
         YGRsN5knSWv4UqmiCHkdyNend/GWm6A/xa1JjExxlRHfG3hgRqVuVqTLVj9JWB8M81nA
         Mp8OpjgbuqIs0d4Iw0Gz9/w1v8U5HxQu6XjuBjDm9Voy4M5nJP5dwtxe9B2DIaaaV7fx
         oAY0sVg0fOAMcjNUQCrXegjzhBt2rNK8lNu/P8OpIWWpDC4gMcSMLEr6Bw3HH8K5v3Ia
         g7SslgJBlLJqU7MQFGkhtFGxxQpyBPpMratAGggHlCx697Y9FnWiho/04/P7M6pToz6g
         THww==
X-Forwarded-Encrypted: i=1; AL+hErHXY0fzP8NCScdraW8aGTSbWH4QnNiKvN7VswMiNQd939Fc7dsExLVVIAF03B6DW0pwpFFM5hWOHGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d9pWN67mwpbE0gq+HA+MxohnTBzKWFlSUfx/FBDCAzjHSEXQO
	hdqbNjUFEfSScuhaXt2dmRvj/kteASVGXtYCttLXKC4JECEtiNudZPpB
X-Gm-Gg: AZFdTZfvcVv53G0UEbFCS2JNe2jtjB2IJ+lbdjm28WrZpGWrYqf1vF3eoGoKQ6jM0kv
	cd6jTaOJbAuhTJVKBOinO03QJUTt7nuAF4Kti2gZ3dsoo08JllCdpW/43t4qMARpajH0Ui72AX8
	6kgswSQ1BEmFnd/4r87SN5ujSKeVANlg881chlx8n0mM5it21R3d0tlXBN7RZvlkh7gc2yKDejq
	P+CrV7PK4f16jyaFKqFk9PQuXhxFwvqYqpzBrcm2zRSR1g5WCabYTRULePJXj3IicgUHBXUuKTg
	dOwNiTRDkVW3ebyq4SjlR2GVvZ59GuURpdvaGwP0hjWbO52T7rztDxO1sSX4HwtzMK/AE9RxyyD
	SwYLzN2DRdKgDuexu8YtQk/frmxLhNKxnVtnlbimuxKa8pztJlwGQnsDfQdiFB2xlLg+QF4evs0
	ensoAQfjl0gmS8KvBCaMq/ADZRZd8WhybvyWNw/RKLnoDKzVG7POYt9Buy5y0MxiNYzL/6oCTVy
	aNJgckyZQGyZYx2LjpY/ACIxrHUl6GgAnHBBG5J1dOvNQQACkQebFOJcOKdeU3rEnMM22r1uSxA
	NsSwGHgB+Iz4RESuJUd8heEmxQEEKty0R7nE1U/OfdRADFrWCp9+v9Yzcbz+zdEfBWOexcxW0S5
	QyN6SfSTjI6dQsbWRfgPtNXeQiAwwzCWM0QmF4QewmVaxRXzM1cQ3rWewYSX9ZnVTderjiLoS8T
	lZVnUnYiuqeRBdBl9cqqUfrG/t6gAJlUrSl1o2f2oS
X-Received: by 2002:a05:690e:4890:20b0:67d:afae:b056 with SMTP id 956f58d0204a3-6802dab6066mr1406134d50.72.1796905886991;
        Thu, 10 Dec 2026 04:31:26 -0800 (PST)
Received: from mando.xantu-atlas.ts.net ([2600:1006:b06e:3429:3008:2ff2:3872:bb61])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm2754002d50.16.2026.12.10.04.31.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 04:31:26 -0800 (PST)
From: Jorge Barnaby <jorge.barnaby@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>,
	Daniel Stodden <dns@arista.com>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/1] PCI/ASPM: Release a bridge's link state when the bridge is removed
Date: Thu, 10 Dec 2026 07:31:17 -0500
Message-ID: <20261210123117.53988-1-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210122521.17130-1-jorge.barnaby@gmail.com>
References: <20261210122521.17130-1-jorge.barnaby@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A pcie_link_state describes the link between a bridge and the bus below
it.  It is released when the pci_dev of function 0 on that bus is
removed: pcie_aspm_exit_link_state() matches the device against
link->downstream.  If that never happens, the link state outlives the bus
it describes.  It stays on the global link_list while the bridge is
destroyed, and a later pcie_update_aspm_capable() walks it and
dereferences link->pdev->subordinate after pci_remove_bus_device() has
cleared the pointer.  That walk runs for every removal under the same
root, so one leftover link state is enough to take the machine down.

Reap the bridge's own link state in pci_remove_bus_device(), after its
children are gone and before its bus is released.  At that point the
bridge is still valid, so the link state cannot outlive its pdev however
it was left behind; log it, because reaching the hook means the normal
function-0 path missed it.

Observed on a MacPro6,1 with an Apple Thunderbolt Display.  Hibernate
(S4) is the only sleep state there; pciehp tears the display's bridge
tree down after a resume and the box oopses in the pciehp IRQ thread:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  #PF: supervisor read access in kernel mode
  CPU: 0 PID: 132 Comm: irq/46-pciehp
  RIP: 0010:pcie_update_aspm_capable+0xae/0x120
  Call Trace:
   pcie_aspm_exit_link_state+0xfd/0x150
   pci_remove_bus_device+0x112/0x170
   pciehp_unconfigure_device+0x1a7/0x210
   pciehp_disable_slot+0x66/0x100
   pciehp_handle_presence_or_link_change+0x73/0x380
   pciehp_ist+0x1bd/0x1d0
  note: irq/46-pciehp[132] exited with irqs disabled
  Fixing recursive fault but reboot is needed!

The faulting instruction is the second loop of
pcie_update_aspm_capable():

  mov 0x0(%rbp),%rax     ; link
  mov 0x18(%rax),%r13    ; link->pdev->subordinate == NULL
  mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 = 0x28

Cc: <stable@vger.kernel.org>
Signed-off-by: Jorge Barnaby <jorge.barnaby@gmail.com>
---
 drivers/pci/pci.h       |  2 ++
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c    |  1 +
 3 files changed, 47 insertions(+)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c..8ab417249 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1145,6 +1145,7 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap);
 void pcie_aspm_init_link_state(struct pci_dev *pdev);
 void pcie_aspm_exit_link_state(struct pci_dev *pdev);
+void pcie_aspm_remove_bridge(struct pci_dev *bridge);
 void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked);
 void pcie_aspm_powersave_config_link(struct pci_dev *pdev);
 void pci_configure_ltr(struct pci_dev *pdev);
@@ -1154,6 +1155,7 @@ void pcie_encode_t_power_on(u32 t_power_on_us, u8 *scale, u8 *value);
 static inline void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap) { }
 static inline void pcie_aspm_init_link_state(struct pci_dev *pdev) { }
 static inline void pcie_aspm_exit_link_state(struct pci_dev *pdev) { }
+static inline void pcie_aspm_remove_bridge(struct pci_dev *bridge) { }
 static inline void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked) { }
 static inline void pcie_aspm_powersave_config_link(struct pci_dev *pdev) { }
 static inline void pci_configure_ltr(struct pci_dev *pdev) { }
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8..d86dc1eb1 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1375,6 +1375,50 @@ static void pcie_update_aspm_capable(struct pcie_link_state *root)
 	}
 }
 
+/**
+ * pcie_aspm_remove_bridge - drop a bridge's link state before its bus goes
+ * @bridge: bridge whose subordinate bus is about to be released
+ *
+ * A link state normally goes away when the pci_dev of function 0 on the
+ * bus below @bridge is removed.  If that did not happen, the link state
+ * would outlive the bus it describes: it stays on the global link_list
+ * while @bridge is destroyed, and later walks of link_list dereference
+ * link->pdev->subordinate after pci_remove_bus_device() cleared it.
+ *
+ * Reap it here, while @bridge is still valid, so that no link state
+ * outlives the bridge that owns it.
+ */
+void pcie_aspm_remove_bridge(struct pci_dev *bridge)
+{
+	struct pcie_link_state *link, *root, *parent_link;
+
+	link = bridge->link_state;
+	if (!link)
+		return;
+
+	down_read(&pci_bus_sem);
+	mutex_lock(&aspm_lock);
+
+	link = bridge->link_state;
+	if (link) {
+		root = link->root;
+		parent_link = link->parent;
+
+		pci_info(bridge, "ASPM: freeing leftover link state\n");
+
+		list_del(&link->sibling);
+		free_link_state(link);
+
+		if (parent_link) {
+			pcie_update_aspm_capable(root);
+			pcie_config_aspm_path(parent_link);
+		}
+	}
+
+	mutex_unlock(&aspm_lock);
+	up_read(&pci_bus_sem);
+}
+
 /* @pdev: the endpoint device */
 void pcie_aspm_exit_link_state(struct pci_dev *pdev)
 {
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..fc5724a4d 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -104,6 +104,7 @@ static void pci_remove_bus_device(struct pci_dev *dev)
 					 &bus->devices, bus_list)
 			pci_remove_bus_device(child);
 
+		pcie_aspm_remove_bridge(dev);
 		pci_remove_bus(bus);
 		dev->subordinate = NULL;
 	}
-- 
2.56.1

