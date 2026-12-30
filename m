Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611589;
	b=Frzq1+Of+UJivx4iNRYGQwvEwt0zCqpvkkTWD1DYkzriVz5/evt+BjtMpC2w7LRC0ceJ
	 u5eewrl6fcs8EAI2DSp6P2h2NXGElyS719uggsu83iUBle9KyhQi5F6ZKpCUwp6uOHf+9
	 RVNmYQ0IorF11dk4I6qtzbMXxWsvjJIMaPYuUUTPd6KGN6aG+PU6TUa9Yze9ZZlWExJSv
	 5g31z4iObipWdogTd/eSeJD8Cc91R28rehzOp6bGQyzP58GvTvad6Pjd/0zK67VJQDpsY
	 TXJEa9CloLyeKtQUI1wiE1+4brMSASzfl5IwWtWXRsjhO7rYhCi3qL464MfKpNqbTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HVBhVxira8zGOi0VqfjsoyyOb14r1zx3oaTuaolXZnQ=;
	b=O66OjFERgh1rVVF7EVAVpWPE9A1z70MU2oCqtfqQ38vGkQ7+GXULndaaB31s8KiB1PBH
	 UIIfIO9HMjKba23LPk4hzUteYauKdL6IJ3uDv2rU5x6MZg6gHc7qTAwRLmPOB5m65hTAL
	 bR3u5Qu1rhy/5a5ZOLaYmHnoZO7Cr4TZM27s9hjzXxI1ApsZpU7F84rl9IpsugvpbYP7o
	 TT837/xqx6gx61vhQVoiSp5tEtJOMfMRaQURz9X0RIJpUQUYQI4Ln2+l5M2uH028mpn+j
	 GiWg43g96L0CkVZZQALOlwXyUA1RrGa0kRm1cojii5s8yNv8F3Xf1MgeFEG5m4kkapg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY0Dolv2;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74014606A685
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74014606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY0Dolv2
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4080486a12.2
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611589; x=1799216389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HVBhVxira8zGOi0VqfjsoyyOb14r1zx3oaTuaolXZnQ=;
        b=KY0Dolv2O8jhlbitu2XWaz6qVbkcxGnhLjeLgHSthlhkAOqSay0Md2z2iC0Pg/G/X/
         paLc9sA3q8cFYwaj5C+DeGCIJdED+m23szHGToR1Ylko3SpIrjmm/z3fyTD5+/Ax0kTi
         nCUwb+5p3LNPoxgNg0dm88b/YMfGIeukwVaAck5hAGHqaLw+F3PXuXWQvy9E+A0cotLC
         cOC8+UwuT7VvSfdCJfkUVij3s2AJIwDduvAkp84515WhtpzucpoXvg1CplO60j5GZKc7
         eb7vtYi1kuCeR/cOnxebx7HMlRtV/wf8pRLt8KjdX9qNqsBRd0+Uy8PccIlSiKuaazSo
         mNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611589; x=1799216389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HVBhVxira8zGOi0VqfjsoyyOb14r1zx3oaTuaolXZnQ=;
        b=HYLhfba1sS9YKxCd3Dr8ioYXMCbpi+M3uyEh5TNUUivcyu/KZRmEnPWiorA44LQYYj
         WyiQuuB0qZqJ6y3ByZpCnpjMW29HeS85hphoAzCl4TX4N34Wmu7SJb9kmiNAdVX91Ay8
         1V7zOW2q4kAq9Lh3Q2pPDq8g/BtTQN5DwnoXIgF7Ek2bQF31T2Jaqp5vJCIoGrt/EqOP
         tfRwjk6uixR8NsY1cmC0ry7bczoIjZ4uFLiURaLecZU4oIPrFI7J0n83Ks5rQK9Bu87c
         wTWi2EgsZWYdbQSrHT0VraNUpnTphayhLiksWAWlDYjOquWHQzMD3N2KDI3u3YhGoHIj
         gpNw==
X-Gm-Message-State: AB4q+uEsuM1qPfM8ZPXac/MVsu5igSXkDGiPAY9Y2/4cNui7cMJcuHhc
	5MnLDL6Pty6QUVTJeetto7QRN0ZEagaKznbUwpth6VLufkG62Shsat9l
X-Gm-Gg: AZFdTZdEgybdpdiuf4fqRdLuy4WOAGkRl75WEOcBSk8T3+eOU1BL6dLOclxWLx1PJ+w
	v8FySwse4VBKvuMYG0zoyOqD5hiw1g/5SW1b7mxOwPtFWZfQa+qcq5LMS5bC/ccT1x4j9VqaiJO
	EI7rOVgHm1KYIRSAU5ecl1kqg1UqBo5G7j7WXbSf7RLSGPdr9XSKQSBJKZr2YrdjoeTWLlKMJLH
	ywdVzBoUlNg3iRmHPAoElRtKN5fTdwG+mjG4RptD58aHAtwZAx7rHxKDD5d7oAdg35pmDxU8XwM
	DySg/IZfq8e2Nh72gzq03xE/cpIDNzyy8CDMA/fS8n3ygSUBInmF4Mj7vmTkPr6gXFeEG/+BmmR
	VVCRYvZOrLM2vkbv2wYZ75o1qHREhR2ddvLe5XihXFRggy4r51urEg47Y4Dqx6zJyeMg8oQNBjD
	5N3pk4wqVDAKqYKPFoh7ZKYXvLHrwNXjlTMDZlFDsgK2lTglUtl0AHDoNzhq1EJ/U2cQh1eCXqO
	sMYm+e9RCpbdbMQiG3DjzdVehc8Heu5369q7kvr9rRnKaFvYyYbsncm3/gOf7rmnhDgizJwrs6y
	Q/0haHDQk6ow/8Z5stgyEeQ4ZfJX49d+DwlDt5YOfVRHNP0zp1dK4VVgtEAN6XttWCOV1rr3MC6
	IL/ihYTwzuCb+cr0/Z5TTokwSdGkXGpnJL59Ef4BXuk3b3TpX4QsTKDAnusxzKEoXMTnSoYZBr2
	mlFOG1OZVPcHlheVqQei8+G5LCPh7X2qvL6HefTz8lglvqJrYrn/VQqAWlINQ=
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr19842813a91.16.1798611588643;
        Tue, 29 Dec 2026 22:19:48 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm20046068a91.4.2026.12.29.22.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:19:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	tianyaxiong@kylinos.cn,
	rathodpriyank@google.com
Subject: [PATCH 2/3] PCI/ASPM: Don't save L1SS state read from a device in D3cold
Date: Tue, 29 Dec 2026 22:19:26 -0800
Message-ID: <20261230061927.1659072-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230061927.1659072-1-rosenp@gmail.com>
References: <20261230061927.1659072-1-rosenp@gmail.com>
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

When the ASPM configuration changes, pcie_config_aspm_link() calls
pci_save_aspm_l1ss_state() to update the saved L1SS registers with the
current contents of the device.

If the ASPM policy is changed while the device is in D3cold, the reads
return all ones, which replace the saved Control 1 and Control 2
registers. On resume, pci_restore_aspm_l1ss_state() writes them to the
device. This enables all L1 substates in the device, even if the new
policy disables them, and sets invalid values for LTR_L1.2_THRESHOLD and
T_POWER_ON.

Update only the L1SS enable bits in the saved state of both ends of the
link, with the values that were written to them. The other fields are
only written when the link is initialized, so they don't need an update.

The call for the upstream end of the link is not needed, as
pci_save_aspm_l1ss_state() does nothing for a Downstream Port.

This was found by code inspection and is only compile-tested.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pcie/aspm.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ff5239301df6..3a4a33cc99bd 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -844,6 +844,26 @@ static void aspm_l1ss_init(struct pcie_link_state *link)
 
 #define FLAG(x, y, d)	(((x) & (PCIE_LINK_STATE_##y)) ? d : "")
 
+static void pci_update_aspm_l1ss_saved_state(struct pci_dev *dev, u32 enable)
+{
+	struct pci_cap_saved_state *save_state;
+	u32 *cap;
+
+	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_L1SS);
+	if (!save_state)
+		return;
+
+	/*
+	 * Update only the L1SS enable bits in save_state. Don't read them
+	 * back from the device: it may be in D3cold, where a read returns
+	 * all ones.
+	 *
+	 * Depends on pci_save_aspm_l1ss_state(): cap[1] is PCI_L1SS_CTL1
+	 */
+	cap = &save_state->cap.data[0];
+	cap[1] = (cap[1] & ~PCI_L1SS_CTL1_L1SS_MASK) | enable;
+}
+
 /* Configure the ASPM L1 substates. Caller must disable L1 first. */
 static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 state)
 {
@@ -878,6 +898,10 @@ static void pcie_config_aspm_l1ss(struct pcie_link_state *link, u32 state)
 				       PCI_L1SS_CTL1_L1SS_MASK, val);
 	pci_clear_and_set_config_dword(child, child->l1ss + PCI_L1SS_CTL1,
 				       PCI_L1SS_CTL1_L1SS_MASK, val);
+
+	/* Update latest L1SS configuration in saved context */
+	pci_update_aspm_l1ss_saved_state(parent, val);
+	pci_update_aspm_l1ss_saved_state(child, val);
 }
 
 static bool pcie_link_has_aspm_override(const struct pcie_link_state *link,
@@ -1111,10 +1135,8 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 	link->aspm_enabled = state;
 
 	/* Update latest ASPM configuration in saved context */
-	pci_save_aspm_l1ss_state(link->downstream);
 	pci_update_aspm_saved_state(link->downstream, PCI_EXP_LNKCTL_ASPMC,
 				    dwstream);
-	pci_save_aspm_l1ss_state(parent);
 	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
 }
 
-- 
2.98.0

