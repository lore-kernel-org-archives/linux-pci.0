Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611591;
	b=szLfSr5zTlBjAVkKnW+b+l0pLFZLMPP/rX28YD1REZZDaI+RkYZDOEeI9hUmlc4R5xkW
	 PErtR8YdTzxt2VvNKDchBFmtJp5xJBIFS/1bTLtEIxwNfVmdKpftwbffGiDjRTWdjprPo
	 8gu+38Kf8aeas5bfliEy9zzSaAJCo53zz7gr1N02fgY7WxwEvEkWJyQ4DtFIZlMaHCDxX
	 WnYUVMweTZKaCeyPPdyXTYkTufkuTvsaF7Y4v20De8HZFynPwTWsqmek+Msl/KInQqEcL
	 3dXwcG1+QaHg+4whvDsOcG+22/1Ab4gFvbJ5kThaeLXyummOwHkzMzlXpbHssS3cNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VORYRDegdQH4evcrg773ccVTkLcR0BKubX9sUjNDwLo=;
	b=UJSKxddTEziH3QcjKHC8WZqVDIk0jmPSckGuQuBSvAwUzbixdm67J0kQ+Wg4SAPXv3Eg
	 Be3BifJq/6FjWVII1pT380HxMZUzEfXjPCvcWm019dL89epKglf9VrfKaJnbv3LMhNLmU
	 D71V7uMggbJA5iFpcJ1MMF3fFbh5p5MSLFrsvG4Yx9XCgnlizSc6z3yh8ybuPp76pbd7C
	 ZmzrEJJJPyM9lyq61xPxwWfJsUYFIi7Tbo2/0g1jRGH0G7jUpWB5a9vWmOB3Rs4sEK2v5
	 Ruam5iQCuRz3B58R72hUgJaRCN+CsfR6vXe3G/KVXSHcvjUc+8T/IFmTHlIMXO5uKKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cz2LVomh;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ECA606A335
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 06:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95ECA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cz2LVomh
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so2688608a12.0
        for <linux-pci@vger.kernel.org>; Tue, 29 Dec 2026 22:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798611590; x=1799216390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VORYRDegdQH4evcrg773ccVTkLcR0BKubX9sUjNDwLo=;
        b=cz2LVomhQd/3k8uGD2WqLPe/YAw+k44PG2NhiyhVvaz6WeCGGRIweYQZI9qqzu5hRQ
         7kuXvjQGF09LdZpcY+wyFOoigwNYkuZD4/lzMYuGYNMCy+ssBKqQO+lCdLlNxOPw/Mn8
         5/JIaDATz+ukjLefafUyAQNyMGnvRJUwEw/hKXOmYG1UvTiYI4cre2ZNgt6nlo5zo3L5
         XIh/P0XTGA4JNzeW4K6Mv0hkobv+NyDUSZmUkdIsKLTNyoT7JOUR4quiDQM7XPaGbGXh
         no1kpgLJcx8MQ1NBvMMRE0gRMXO7ZpYV15ztwg8vst4xpExM/AQ7K5iIOh9CTCgilIyb
         mO9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611590; x=1799216390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VORYRDegdQH4evcrg773ccVTkLcR0BKubX9sUjNDwLo=;
        b=iJJHGGUELmlVHb/9VfpuPgsSxOh2S0l+o9NJyDf6h0i5mLLHcRyNfzrlfX9V8PEyRA
         3j4ArO6fdhDJg0ig/qcnENP84sCe7c289ZPhB9G2Xly1wP72zAduLLjJqoGiJJTPSfL1
         pPiECThBxqmktmtwKtiVEbO6zrHX2SAKVTG9bI3rxuxUWTzjmcrs9Cp0XB5whOh04vd1
         LEnF9pKorDfWSizduDG30XNqxwISoysr78qMpjyfm0Mu1JPoIbA1z68CmRJIhZwlyZvf
         TIovm/DPgAkF+CfgLQJo4zkK/oLJ/OiJem9ZeY0KefxKH40rndP2DQf+7gAYqkopfjx3
         IP4A==
X-Gm-Message-State: AB4q+uGtYa8kmBfYMdieJD6tn6joeFPI71Aif1AupdbzsXUgxb+lMBmQ
	Sl64ovYx8Uv4saYKOMGgrZlOu7D8lfW83gKHvaziQk4NJRtOc8YSvhYi
X-Gm-Gg: AZFdTZe0JImo1VV/YcLMK06dR8O0Gontu1esbl4s/s4TmEH2a3ZJu4QnPZJ4hZ7FT0H
	6hC7LkMpdrBecJP3GLD7l6ALzmzOId//GScLArjXBH0m70vy7XyDetKjFt6YIP7GRk7fzysVrBI
	lRuCZa6Dv9Ie4SsgBajoA++/+pxOsjDfUj23c+smBnAikeaV6e4tP0d3iAgBy46waIiOtylPp1y
	elG8cUDkUdfR8RagcX5g9Y9asU1wmWz51OJU/rQs4KA5fFhH/b76SXHt6ZqrmcPuTW9VVKW+20N
	RkDrAoS03tDJvegom68w0KER8b6Ik40WIMoTNsf4nua6gtTuSKnYXvzaqgpUU2vv2KNhIzW359R
	t3Y8HDKOWdz6OuXKhjSs8Zx/tJLUZO0imNPcBgaNXJuVjkcQZ9CB00Nh+ey16FQP67PSZ1drTbp
	RX80Sf7ku3SobIRUV9fU3QJpm1m7xv6Xht1kqA8L9KMWg8pFHdRz0j+cyqgVCunTojd5SlmOMxI
	JswxUnxNSZQn3S/ThDdsyhMVWBwKWDK3qH7peJi5bZAj+0/ywvZKI09cWtnXgC9QpyG8SOuy2AY
	W8zhMCd6TUxJkK9zvJsbyTfvqRl3eLtUEKKRR2R8i7/voMoeuOHpxhEFRp05fU4t+AqmZxIVoyq
	bMT/cuO4zLXEVlT1rA+uDRNABl1KHMqTLEJWws16ZAc7SAk4Gvb94nuaY2UfH4nsFhgkBYluvwS
	izmLt8HAcELWDJ8XBRNg20izIwSgzvB2OdzWhF1pI/zlPS8ZQnRP3WfKpRakc=
X-Received: by 2002:a17:90b:54cb:b0:3bc:5add:4db4 with SMTP id 98e67ed59e1d1-3bc5add5698mr9251105a91.29.1798611589748;
        Tue, 29 Dec 2026 22:19:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm20046068a91.4.2026.12.29.22.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:19:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Vidya Sagar <vidyas@nvidia.com>,
	"David E. Box" <david.e.box@linux.intel.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	tianyaxiong@kylinos.cn,
	rathodpriyank@google.com
Subject: [PATCH 3/3] PCI/ASPM: Update saved state of all functions when configuration changes
Date: Tue, 29 Dec 2026 22:19:27 -0800
Message-ID: <20261230061927.1659072-4-rosenp@gmail.com>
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
index 3a4a33cc99bd..fca2692b534f 100644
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

