Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172002;
	b=mYigbBFXET2XEkUJOGcEazcthF0AcaUMsS6vep+3jCaGlkBO0pRGBP8DqxAaiiknNDDB
	 M2L3rk1j2q/Znvqk8ds+mrh75s3Y7CpjOQnogHXhawyXIa1kYqnCWXdQzSfdDvl/LV7yI
	 DouNK1O8SoJ731jymU+5Sjx6q2cfHC8BgVlqS9kihpJvS0vK7jyCE+LZ0FKLOQCIBkYJ6
	 IpDDENCsT/Gz72390UUmnIEzeMcKOb5KfaLXyVL1YtyVw44cOtnejpbwDhgFpeLQ0CIHT
	 cxrmIyjf3UdUV97mU3597wVUMXq+BMSFZpedyHVFRSZBR+6iORv4nGxxCHFDVX8H8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
	b=fWeBt5IzeRnUwLGJc2OOmOcPeBNugPDTVs3QZPFdnnmKAxMDoZ+wma0m4j3svTDues9L
	 bF2MODt1lwBkl2Hmht+4MQDCdaJR7bLW/pdZWA4bLAr4aJf7GUeCALBxNq8S7ObhEc0sH
	 YLq8X7Hbl9AnIrf0ApDtOkb96Hf+qRJWj2XdgJLGl7XmzP6OSXxhRwDBrnq5AZfoIBMQZ
	 vPDZCYmZ6mCG/IcDq9QPMjH4BAB3GNyUQTbbu3qQrk7RjCPuejgz33riMbUrw3eIHEgsi
	 lVRmFNASbIKvPAJ2PgiXcZqGX9Atsw22EPFipwKrG2aEfhCuRjQvjOglTRx90s/BWXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELaXSffb;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD69606A680
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD69606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ELaXSffb
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86320da67fdso14106409a34.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172001; x=1796776801; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=ELaXSffbihgy9kKmdIByI6bCF1Y3NLcO/qyTaD52+sRe5mLH6UlcZcnMw97hXkao5E
         JegxldKqah5aIzivIjF/Z5FNRlgIpuQExmAe0m66PTOdJiWjZRJFllhHO/Ft7CAgmMbY
         jae+l7+luQ11dcCYY3NIsOInHSf5ljjtuVxu1qJzoy6oTvJ5XGH4bkRwDfKT26UOP4N8
         wQfCsLTOxeD5hGCVoK+48xP6xbghL79efUFfbM/uof05dyZeCOGwWJO1+/Na1I+NOMLv
         ZATrwl2yCC8AfTK7u467RsCDu+3k6bX3DIHzGAZzVaANlJinOwFmOQ3za+7xNE3oUSqY
         au4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172001; x=1796776801;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M4pFkIUq3m5Fnp83ium+81PBd1Q84Xa6BEogyaCatM=;
        b=1Wn8s/k7FYXA1hR8b0ei/KXiVbQynWEUbSIsqj0lygF9bMnPs15GrPLqAjhyejUtKK
         Q/r0aQyXLoUZfofI2aII2nepSl5U2WCbRusr38rvdEqFR7FChbojK0In0oE1dwbpKqxV
         Ql+HkBR3Me3dbFNAgT85CM8C+BxPWkMjM06EALIJqMovxE0Jk2zmcuEOyFqpcKAawaJJ
         DGIdqGmLXw/53eWIIqsM9dIldhtH606uyAAHFeY1+XyWAfaQN9GawCFd0Ffhat7oNlsA
         fhYJ7oNiMar/jMKms7hPEEV/lZYw0TO+HouwI9bhCyR968iumFwoUYRANiEqWvwJBDNn
         xz3A==
X-Forwarded-Encrypted: i=1; AL+hErENsdivROv3YPS5MyRQdFrRmGPWeIKEksVUeohy+8aVkyQCd2KZ0NaKACxdrqTu7GLyvy586KnuUVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RvwthTNJmghC4YL6Vaouk9nUa/hQGJz5ERLXlOaXNLFXjAa7m
	dDZS9G/ZYjdNbMuvEI9/VEgxdwT302zyQDLEMbEvJ5uCdvBixRubuai9recfAJpwy65Y9mKTMaH
	e4Sqk1xIHTAtb0A==
X-Received: from iocow9-n2.prod.google.com ([2002:a05:6602:c5c9:20b0:9e3:2593:86f9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:16a1:b0:572:d0fb:ae64 with SMTP id 5614622812f47-57a0bb6f16fmr38049527b6e.54.1796172000719;
 Tue, 01 Dec 2026 16:40:00 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:39 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-3-dmatlack@google.com>
Subject: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
run-vmtests.sh reports it as skipped rather than passed.

skip() exits with KSFT_SKIP, but the EXIT trap then calls
ktap_finished(), which exits with KSFT_PASS since every planned test
either passed or was skipped.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..6cbee44cd27e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -50,12 +50,20 @@ EOF
 }
 
 function cleanup() {
+	local exit_code=$?
+
 	if [ "$KEEP_WORKSPACE" -eq 1 ]; then
 		echo "# Workspace preserved at: $workspace_dir"
 	else
 		rm -fr "$workspace_dir"
 	fi
 
+	# ktap_finished() exits with KSFT_PASS for skipped tests
+	if [ "$exit_code" -eq "$KSFT_SKIP" ]; then
+		ktap_print_totals
+		exit "$KSFT_SKIP"
+	fi
+
 	ktap_finished
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

