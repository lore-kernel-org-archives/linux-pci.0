Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422382;
	b=CpKsODQts38o94/lGp3iXlig9v+8/Qdwo/oGz0NmO6CQVe+kxb+tU0ACD2eAPdjPmu/v
	 jZHW6rSTe07jGZG3M5n9oZuzqqHVmqoa2Qnlsflyy1wHvnUTu/0gp3Mz5I0XorK37ogel
	 MgsYxnwteJyIkcaT0JYvLJKsbfxunwK0nEOVG7ftzoWY8nwyBfr3f48bE8xYqcpXMrroK
	 r0vIe3YWZyrQWpwUR5BluMxDgBMdiQwzkWGutqCivZZx5M2DkjC5uA3asmNe9A2v/Rnuw
	 bQeCGYMvmNgaCix/nLFtF37zY4n0YMZTWTmJwfRlpbF44OPR+l/t8derdT+9I3GQVGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422382;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=AKgicNIcG+LRzMev0ALk9DHt/oUmch7jQYOIh7fdam4=;
	b=A+cTJ6btutaaA24kA4f4YcP0OeYI+DUuFEvTXw0UcrA10Zc3DRbmZNLy9Hu3dihDlXzs
	 6D0mXhK3HQA6cldl/1+6BazOl0q5UingUE1nqDftHumqqk02ezkvpCuaWrk5IpRtmjFNj
	 mbkcAvFmp4V2ii5RJN7AFPmb8RE10mrJpjxjGF+wL2FnQ+C3aLaGAaK4J8GM3mKOdox3L
	 LWIPsQIRoFRDc/h7rvmrhyFw7lMWfiGxc918IYVeNG9nigIEr6RwvZLTO2sfDEKrvJ75H
	 o5AnqRUXPURvwfLeEclbO9cxa5AJSUkws+hLi8SOXn2XYbfleNzZPVVvMpudxE2VjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yLqBOnic;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBAC606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 11:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yLqBOnic
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 898551A1ADD;
	Wed, 16 Dec 2026 11:59:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5F32160887;
	Wed, 16 Dec 2026 11:59:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 541E9103C1BE8;
	Wed, 16 Dec 2026 12:59:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797422375; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=AKgicNIcG+LRzMev0ALk9DHt/oUmch7jQYOIh7fdam4=;
	b=yLqBOnicaQfP5szjEmZq78KsiUdI5dSmux9oCKW0uZEq3jkt0oCOI6WKEbMrDwFuZjjrT2
	kdWi/GPnSTt+zqKhhWh+v1GlKv0AwbCQ+E+rINSbAn6aFpGx9yf+D5XnUNvVk8QWkpPTje
	bnJtVnd9UU1jWsGYiIK7nKLduJ2CFRc7d/hs1NFVi2wXFWmvdcnoyq4c68IchX7itc7HaE
	yWlz1RcHjzjgIG//PDci9CXUDFqfk2fYmJHAJJTA9lag6YCN07CgBOwog7cXynTOQMqrbH
	autgl9siNh+Cz5ejO9w5ogeHS91rKpnssPPTjkmHAWlzTunNt3Fh24eznEoEWw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH 2/4] PCI: pciehp: Re-enable notifications after slot reset
Date: Wed, 16 Dec 2026 12:59:03 +0100
Message-ID: <20261216115906.103709-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216115906.103709-1-paul.cercueil@bootlin.com>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

pci_restore_state() after a Root Port reset can restore a stale Slot
Control value captured while hotplug interrupts were disabled, for
example during runtime suspend.  Unlike pciehp_resume(), the slot reset
path did not re-apply the notification enables, so subsequent hotplug
events such as card insertion were never signaled.

Re-apply the notification enables after the secondary bus reset, before
unignoring link changes.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---
 drivers/pci/hotplug/pciehp_hpc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index d804e5bda77e..9cab3dd5aa43 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -996,6 +996,13 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 
 	rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
 
+	/*
+	 * The reset may have restored a stale Slot Control state (e.g. saved
+	 * while hotplug interrupts were disabled during runtime suspend).
+	 * Re-apply the current notification enables, like pciehp_resume().
+	 */
+	pcie_enable_notification(ctrl);
+
 	pci_hp_unignore_link_change(pdev);
 
 	up_write(&ctrl->reset_lock);
-- 
2.47.3

