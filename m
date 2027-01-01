Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762219;
	b=Acv6D0RopNgWJXORj69IhsVer1kS3BSSjbHS2Syb1BQHSmsxqB+WCG+tLQTeW3+hRqgX
	 UalYn86L65Oj21BkjRd2jmtvKRHCkgEg9wwubCp/ihjyh6Kf7AvMxg+Jq6YLjmZgorDeO
	 a/AjG4AAd6x/sO4h3fphaFoXqmjw/4ORI25crLGI5a6uYDW990JF/vNN+R07YFGl/52O9
	 XrRIOAJBQHyZbXmH+iIWO32+hPtTU0yxjuGvizMkLdWkvo3ZN2h1Q7QwnFy5Vle0bA8SU
	 CqU08j+3tvXfw7h3zl6uWJeX5gZhbjAkTGyxz1uU3auBE3VOY6tqhiaVDKxcYOr6jlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wjtZ7hQhApDV6NSp8gB6Fqb/0qahRmo2TEZF9CRlups=;
	b=AjKzx1bnj/+iJYsPHsMx9Dr9fLFbuVDfXIGT7TmUKkrnkjmPSJxs0rgxsOAtoqWq9xnL
	 vI6TBukqCvy7lDQpGa9DDM/6m6AtVaIWQfJFLeD2W2hrEfOkoLwHL2hvIWo/HwKP2pcPq
	 Joi3lItU0eU+oAyHy5xKOxktGb0AG/NurUW/2cE4pheFIUXLcDsrnAqQRzBhI29MjZc1W
	 fHRunu70MrQve+B5NlFEWnEBX19ubULFRy8wH97OBNTni09OlmhzGukJJgcrNZn62/5NQ
	 wVaFdGlcm17J63iC3naPwNpDLL7Tf6PRmD23eYUndEMXlV48CJ1oh7XiOel/goVNOfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nowEaz96;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFB3606A6A2
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFB3606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nowEaz96
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d6231bbce7so5776125c88.0
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 16:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762218; x=1799367018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjtZ7hQhApDV6NSp8gB6Fqb/0qahRmo2TEZF9CRlups=;
        b=nowEaz969hTTVSwuvMSbQcHdUizh1tE04sD8cyZP0rkv6VQydve4t9M7oOgDuLOS/P
         PH6IrdsE5fAQlp8I/CRAnAXjIVO3Fk4YKXG3AlvfO6ezspQ6XTDABtlM+k9Fry6KptDx
         AXJLbS2L96nzxRwHrUmNEk9hXeb214gVJwPOs2xrBSU0OAyqiDjb/sm63xzIW/Zq79mb
         ZqcKen54qNJ43yMPWx5+07BKhloeX02JyC6aT1sQWam/5qDdugHiYOd293vt3DMcDLuE
         qW6sREWxLDlUZIaeE9Jot+KfZVfWSDnMCg6tH8KQmMNpFbX3YGimzzHmWkHRavI8cE8g
         i7/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762218; x=1799367018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wjtZ7hQhApDV6NSp8gB6Fqb/0qahRmo2TEZF9CRlups=;
        b=e9XO/2zCxoCYmM9ENXrL0V686cEM8y4Qawrpy/Cm/5gHgbLWDQV4ND3ydkgQE3Pf6U
         O1pUeAqoO9gueoc+Q8ocMULjwQ91CeqeRw0dyMtgH/7KfpAdvENX+HodewDIicSzzQJk
         M61FFUSEhq9ew8u/MXxzFsj0PuCu9SWkU5eBtyQi45cKVLssAzUBACy10Xi7DNjgBAjF
         nqWUzgEDpzx/ugMtjCIUX3kFKBta4M1w3FvnwxD3Q4VRc9Z9UUV2i9TAowzBGpWqKZuq
         2uqm9bOfBXfkPCKJol9gT2jyTSR+gvjJwygsO8u9fKaq7iSqUjqxI4I+PxqPSIncvRZm
         pMWQ==
X-Gm-Message-State: AB4q+uGwwvvgagp6fTCdw35iWx7Zt76CPyeBOcOn4qx3/sCigJ0Wumqs
	5gGhV+wivSylFwUvTfh+FuNuREfnpgfSgNsUSLkD+1XwsorFxgxVHQ7OdKeS3Q==
X-Gm-Gg: AZFdTZcCtERwBD2oL9C8pmeuwRnNxpj+uaJFQ9Dj1hOVg4y3Ne3wQ6zt9RCaxo15OoB
	GWgOeV3b88YVgJs2DhzPPDanzAj6YqruAhnC+OKBjCiLJ0SC97O45rFzYMvf4U7+G3vc7RqDbXS
	nUe12cnRzmupUPmLbPk5lYZLOlXX1zu53rU751rOHPdIt9TpQZd846qdbFKF7BQgR7lUi6A0acS
	mWpTQjFeJz3YgzyDQOcLK0f9BtnuYgP9kYUQz+lujIsx+6J9Ss+5ESTdP8EKMLxq8WRvFX9vx0g
	wYrnPvSWSGbD0uGpPkvYZIQ2HFGE8dTGukxLSU4q4XpeZlbmxXmQiJigYDi8SxoOnbA7xOoTsMt
	6nGhONnMxwNoDDXWytKMJuRv2JiuqGLNvU0l40ETIYaUF/qfzmWjIkEnsl+FQKb9a2ScWopZh/q
	zXRe0kSw0uZY3NCeJlzAUQuEwO7PGkaWYgolcBd6E7uCZ9XmW9QeYxQeFseQaQJfFE2M9Tx3j3b
	X+64FeFeL9/sEmpc/e/kGAfJdEVo7ThoCbcCQwVRJnPoe5uH7O0e0y224W/GyiSpabikUAFNguz
	XsxQ658WBvq4A/g4fPkO7OnNfJmcl6NfE+vQexi+gP3NLfcPYIz8HY2IryT36ZeFX/wUQehT+Jl
	1hCewYrqEARf01wIx8sBga0L3BkMM7uO37QANRYRhzTLEdjE0zTEr1c+fjrwRrj6d8MR9vyUTfg
	skc9FxjfM0wR367kVI2h6lm8dubCQ8YZBiB1inBCkgnCRaw34qdjvPZiKNC4w=
X-Received: by 2002:a05:7022:ea32:b0:1b6:2693:9d05 with SMTP id a92af1059eb24-1c9b7db2b2fmr41002616c88.16.1798762217925;
        Thu, 31 Dec 2026 16:10:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm110306710c88.14.2026.12.31.16.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:10:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org
Subject: [PATCH v2 3/3] PCI/ASPM: Update saved state of all functions when configuration changes
Date: Thu, 31 Dec 2026 16:10:07 -0800
Message-ID: <20270101001008.28142-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101001008.28142-1-rosenp@gmail.com>
References: <20270101001008.28142-1-rosenp@gmail.com>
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

pcie_config_aspm_link() writes the ASPM Control bits of every function of
the downstream component, but updates the saved Link Control register of
function 0 only.

If the ASPM policy is changed while a multi-function device is in D3cold,
the writes to the device are lost, and the saved state is what configures
it on resume. Function 0 gets the new ASPM configuration, but the other
functions get the old one.

For a multi-function device other than an ARI device, only the states that
are enabled in all functions are enabled for the component as a whole. So
if the new policy enables ASPM, it stays disabled in the downstream
component. As link->aspm_enabled already matches the new policy, later
calls don't correct it.

Update the saved state of every function that is written to, as
pcie_set_clkpm_nocheck() already does for Clock PM.

This was found by code inspection. Tested on a Dell Precision M4800 with a
Quadro T1000 by changing the policy from default to performance and back,
each time with the GPU in D3cold. After resume, the ASPM Control bits of
both functions of the GPU match the new policy.

Fixes: 6d4266675279 ("PCI/ASPM: Update save_state when configuration changes")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/pci/pcie/aspm.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b9186f0cb9da..3a4ee6016fda 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1128,16 +1128,16 @@ static void pcie_config_aspm_link(struct pcie_link_state *link, u32 state)
 	if (link->aspm_capable & PCIE_LINK_STATE_L1SS)
 		pcie_config_aspm_l1ss(link, state);
 
+	/* Also update latest ASPM configuration in saved context */
 	pcie_config_aspm_dev(parent, upstream);
-	list_for_each_entry(child, &linkbus->devices, bus_list)
+	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
+	list_for_each_entry(child, &linkbus->devices, bus_list) {
 		pcie_config_aspm_dev(child, dwstream);
+		pci_update_aspm_saved_state(child, PCI_EXP_LNKCTL_ASPMC,
+					    dwstream);
+	}
 
 	link->aspm_enabled = state;
-
-	/* Update latest ASPM configuration in saved context */
-	pci_update_aspm_saved_state(link->downstream, PCI_EXP_LNKCTL_ASPMC,
-				    dwstream);
-	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
 }
 
 static void pcie_config_aspm_path(struct pcie_link_state *link)
-- 
2.98.0

