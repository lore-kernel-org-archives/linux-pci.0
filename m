Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034000;
	b=vcal6ln2UPpE3S/696u/hqP/EtuH2nguo8ndMt7HwQi/fGG/EBSzSj1fEvnDXxlsPq0B
	 388dZYIRKKAem3R5uQCMYgwpaZiXhlSSvc167XWlqHXQEPTPVAXLCUyTcpF1yU9niEW+Q
	 40vSkLotRmsT/qpb1rJJeNZMENUpsVfBc/AimxdJ6Pdex0jFEOZLlkKAEvTuw9pskQEfs
	 CegAXWIgZsGLCcyFKyaRAd6L5DEL7aFpxopET4qGVXJ1TSP1/vHtKdYyIoQB6aHRYhSVx
	 8Ee3moqdSsJW4MmOXg8opbbMpMh7A97l6y9DTRxtTSB9OywQ0Pxeag6Bm4N3/7Mk9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034000;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=3vG3+SkySvBTvhqAllaxbfGMfMKp9m2cyFSLMouBSaw=;
	b=TNhdt7sP4IFEwMEChV8pv5SIfbYJDoo5H6rwrXGtz6IDpD2R42gYE4nUsZohVcDJqk7v
	 JRoAg3eTC61rlQjCpIW/RmqAJ22jj/2gwTApav9dhaygjXKuIsvxCQaCbEyxb9qdDKbTz
	 4K9JkQJnsfTJWwYNJFa8F0TBmtRnkDjUXmJUJ3QvkZh496Pm/FnbhmkyDzt4SA5+OXEIT
	 z2vGQ1ayjV4B01bjPPuXTkN+/VcnNqvTSKckBkMgwJL6c3kTITu5LO+3oyuq2LOhOfj4G
	 mfQy3p7AMVl5c+ySk/v+6Olly5IO8TJw9jUZ5SXX6t5rEG1tgISn/PcTLAqASuKmNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jj6tC5Ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99D8606A689;
	Wed, 23 Dec 2026 13:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jj6tC5Ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EDE31F000DA;
	Wed, 23 Dec 2026 13:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033999;
	bh=3vG3+SkySvBTvhqAllaxbfGMfMKp9m2cyFSLMouBSaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jj6tC5IbTvENn4vO4nGAqxpTruQn5pJMx4evarJMkpMR9j2cgzUwSZ/0aaWkomtAd
	 W9ko6+YR4MvcT5q2AO4Y3Ay4kWGF4pMQLRqTStBD3kfUol3YX2olT/RlOuEh4ylEt1
	 uojsxHMqjOdAUi/o3ujBSSa0q+ScihSUHUv5jVnsFH+ZVacdju2jPc9FIuts+M+OkT
	 zZOfAQyeXn3cfIGLXpJJzVi0/RI4LLFNl9Y2V9sprHIqcB2nTWnlUzEH6f1Eoi/LD9
	 JeeIx77klzWzWjZWmXeic/gkjSUOlCPsZizeYYpNwE1rgytJAws50DcXX1Z/fyEoip
	 wNyVlagGbxOKg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Date: Wed, 23 Dec 2026 07:53:03 -0600
Subject: [PATCH 1/2] PCI/PME: Allow quirks to disable PME interrupts while
 suspended
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-amd-usb4-rp-no-msi-v1-1-edf94f443358@kernel.org>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>, 
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>
X-Mailer: b4 0.16.0

Add a per-device no_d3_pme_irq flag to struct pci_dev and runtime PM
callbacks to pcie_pme_driver so PCI quirks can keep native PCIe PME
enabled while a Root Port is in D0 (preserving in-band PM_PME handling
from downstream devices) while disabling PMEIE and clearing
PCI_EXP_RTSTA_PME across runtime suspend and system suspend.

On runtime resume and system resume, PCI_EXP_RTSTA_PME is cleared and
PMEIE is re-enabled, keeping ACPI runtime wakeup working cleanly.

Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
---
 drivers/pci/pcie/pme.c | 49 ++++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/pci.h    |  1 +
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 4996cc4789f33..210824b387f57 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -375,14 +375,19 @@ static bool pcie_pme_check_wakeup(struct pci_bus *bus)
 	return false;
 }
 
-static void pcie_pme_disable_interrupt(struct pci_dev *port,
+static bool pcie_pme_disable_interrupt(struct pci_dev *port,
 				       struct pcie_pme_service_data *data)
 {
-	spin_lock_irq(&data->lock);
+	guard(spinlock_irq)(&data->lock);
+
+	if (data->noirq)
+		return false;
+
 	pcie_pme_interrupt_enable(port, false);
 	pcie_clear_root_pme_status(port);
 	data->noirq = true;
-	spin_unlock_irq(&data->lock);
+
+	return true;
 }
 
 /**
@@ -396,6 +401,12 @@ static int pcie_pme_suspend(struct pcie_device *srv)
 	bool wakeup;
 	int ret;
 
+	if (port->no_d3_pme_irq) {
+		if (pcie_pme_disable_interrupt(port, data))
+			synchronize_irq(srv->irq);
+		return 0;
+	}
+
 	if (device_may_wakeup(&port->dev)) {
 		wakeup = true;
 	} else {
@@ -439,6 +450,36 @@ static int pcie_pme_resume(struct pcie_device *srv)
 	return 0;
 }
 
+static int pcie_pme_runtime_suspend(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+
+	if (!port->no_d3_pme_irq)
+		return 0;
+
+	if (pcie_pme_disable_interrupt(port, data))
+		synchronize_irq(srv->irq);
+
+	return 0;
+}
+
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	struct pci_dev *port = srv->port;
+
+	guard(spinlock_irq)(&data->lock);
+
+	if (data->noirq) {
+		pcie_clear_root_pme_status(port);
+		pcie_pme_interrupt_enable(port, true);
+		data->noirq = false;
+	}
+
+	return 0;
+}
+
 /**
  * pcie_pme_remove - Prepare PCIe PME service device for removal.
  * @srv: PCIe service device to remove.
@@ -461,6 +502,8 @@ static struct pcie_port_service_driver pcie_pme_driver = {
 	.probe		= pcie_pme_probe,
 	.suspend	= pcie_pme_suspend,
 	.resume		= pcie_pme_resume,
+	.runtime_suspend = pcie_pme_runtime_suspend,
+	.runtime_resume	= pcie_pme_runtime_resume,
 	.remove		= pcie_pme_remove,
 };
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557a607..1af212b73724f 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -434,6 +434,7 @@ struct pci_dev {
 	unsigned int	clear_retrain_link:1;	/* Need to clear Retrain Link
 						   bit manually */
 	unsigned int	no_bw_notif:1;	/* BW notifications may cause issues */
+	unsigned int	no_d3_pme_irq:1; /* Disable PME interrupt while in D3 */
 	unsigned int	d3hot_delay;	/* D3hot->D0 transition time in ms */
 	unsigned int	d3cold_delay;	/* D3cold->D0 transition time in ms */
 

-- 
2.55.0

