Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240947;
	b=MG94NVxoY8cWahI/6vjQHo7AySHEECYDtm5BdEls0VEfp9NNgdZNsBetFQvt8IBb4QJk
	 bTr9ZwyR0zyvNVq3a0ZYVJU7fO7lOqzEIPEmsYPV29rdRl7nRzSGHka+t8hC0bQMUJSeL
	 kHvIn8tZGrbVYE5dk3HDNiOzE5EGnsGOqgWxWsWK8npISMiWvGdGuV3PfxtZTaFQ5ah0+
	 PH4uql54i0LHeRubTY5Q1EkH8kcfjZUYQyT5SoDqg9R0VrQugcNy7d5XaZ6d8fMJ+kxny
	 l2EVHS0nmNZPF8btab1Yw9EtmDdIlTGAxA/f/1PvQkLSRpZHmrxkhjmvw3rvvbT/TZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4aIbKh/Sz2+wjkU6vIFvri7jYlOOuWYDKTG2cUHsyJo=;
	b=UVWYgyYIl6l5TauWrRxxJWew+mKN/rXBaW1fep1xAWPqVYCPUyfojtOBEvLEojat/MEM
	 5Z3nYLNYoyFjBBUxD8GTa6WTziE3odizFP/9Nayahx7ik4slpMmLJnmJ2w8jE7meVdOML
	 fntFYdHYjEsEEk5VbYeOG1DtmQSxaMIxIMFLqFXxMezJad9D7CvnqOhzOk81NgABpIB52
	 ZpNjM7rBvdNsajHfAydRlMrMYERVkaHnvyynHmdzRa180MVq53nH5XmJv2lUkhSOjtcWS
	 W1X2sti6NuJu4KnpC2K6ZYN4vo7bgnP9nI7U06MP6URyZ7l8muk5v2NIc+drDd+qoaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmgfmhTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82252606A31D;
	Mon, 14 Dec 2026 09:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmgfmhTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F91F00936;
	Mon, 14 Dec 2026 09:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240947;
	bh=4aIbKh/Sz2+wjkU6vIFvri7jYlOOuWYDKTG2cUHsyJo=;
	h=From:To:Cc:Subject:Date;
	b=XmgfmhTQSkdIPtVKaJT34penjzG+Pz5dil1cuQnGFoir5ghuD8uTn3MdQJOEcddD/
	 j75DLiGv04NMrYQXWxRg+ICaJSnqQ95eg7PAjTjsot2QGF532JrImtpOBQLy8XQVW3
	 q24+WkPVMjPcgdZaHbV3fy6yrgrYSAJ05szthkA5I7VuTk59oJ7kkmmYNsDkaZY9We
	 6/96hid/tbj8EnnOesXbwUsgv8Cj5sACk7MlxUmf1Bt7+zEzh41+dHZvOY3oFfcxIg
	 8te1smn2o2b58Qc/O7+Up34rBnInLHo1qHRA2C6pnn6qtGAP5T1c8/LEWg+IWIVI7a
	 ZBeS6bsQeIrjQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] PCI: Runtime-resume the bridge while rescanning a bus
Date: Mon, 14 Dec 2026 10:35:41 +0100
Message-ID: <20261214093541.2800-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Since commit dc421bb3c0db ("PCI: Enable runtime PM of the host bridge"),
the host bridge of a pci_host_probe() host runtime-suspends once its last
child is removed.  A later rescan adds the new devices active from
pci_pm_init(), which the runtime PM core refuses under a suspended parent:

  pci 0000:00:00.0: runtime PM trying to activate child device 0000:00:00.0 but parent (pci0000:00) is not active

If the new device is a Root Port, the device below it is still added
active, and enabling runtime PM on the Root Port then warns "Enabling
runtime PM for inactive device with active children".

Removing every device on the root bus of a pci-host-generic host through
sysfs and writing /sys/bus/pci/rescan triggers both.

In pci_rescan_bus(), hold a runtime PM reference on the bus bridge across
the scan and device addition, as acpiphp does around its rescans.  No
reference is taken for a bus without a bridge device, such as an SR-IOV
virtual bus.

Fixes: dc421bb3c0db ("PCI: Enable runtime PM of the host bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/pci/probe.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index d46c356871b2..589a4cfec83e 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3518,9 +3518,18 @@ unsigned int pci_rescan_bus(struct pci_bus *bus)
 {
 	unsigned int max;
 
+	/*
+	 * New devices are added active, which needs an active parent, but
+	 * the bridge may have runtime-suspended once its last child was
+	 * removed.  bus->bridge is NULL on an SR-IOV virtual bus.
+	 */
+	if (bus->bridge)
+		pm_runtime_get_sync(bus->bridge);
 	max = pci_scan_child_bus(bus);
 	pci_assign_unassigned_bus_resources(bus);
 	pci_bus_add_devices(bus);
+	if (bus->bridge)
+		pm_runtime_put(bus->bridge);
 
 	return max;
 }

base-commit: 96609a399e2d77626bd3c995a6d2dd3287031910
-- 
2.47.3

