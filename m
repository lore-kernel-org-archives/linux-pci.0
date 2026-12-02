Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172010;
	b=Fk32emeCRnu8SpKocyZGiwzB13Av+NluzFMBIc6b8p2MxGLqVDk9iJ1Xwx+dBWXqgG5T
	 wZFxTG0MfwzVmMtLkhNrRkVpGxbfTvvKexga2nx40XG93Ar2ZS4NqZl6bgQY1V9GnJdoG
	 eOGq39GTaCWepo9tIdhPWxh47XbJuUC6EyN1XolcwBHNaGZNqh55j8aj1VXcneBb8XaqQ
	 tS88EX502zS+Ng3+JUQgPuNOIfAhKLtfjpToLgT04Wp1RJxoGcocOB3ypnVQdbE/SG5Ya
	 sFEgwtqAtpQDBPwr/fgEOiSSG6nIjVj5Bh4JbqiCo9v+Ee6nX2bZjxg7v7s41SMyD7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
	b=O2EPpnviZSwPcfht80nlz+XHWcoXF32m4IWuZ24dojgv78BND5RQrs7tcGq/qmpj2J8H
	 oIZhvtlbvUEAuhtIxv0ZdY0qLb8vd2FAV8bjXFxBnSr5ZDQhvZgf4dplrnS4CtsWnKaYO
	 13TQSCV3JEHErJhttN97Vo/Npapk7RzI6jD/8dQeWLiYg6lWMWrn5rpf+R0J4cQjHFviS
	 dNWRb8GBMDiqOKHtpwKBShZO42bhiBrJczhaEzfwlJhILZrNncMGs8tvDj4Gek9K9r2fp
	 4SZSREu+Pr9e9bub8YYyzpXm6GcDmw5f28gmJS5W7SOo6u6gtiiaC3TjbFssVmubBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67B560A3808
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D67B560A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=okKndrvP
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-574f8578e48so10927572b6e.2
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172009; x=1796776809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=okKndrvPZ4Feya0N1Fh5bhsDwuAcWHHQm9t4jQgSiPCEgLWUue2h6L2FSgc0iyHAo9
         kwHtbsNWmEAKujssoWGrAtetsS2h5gIL1W9g6RM+mFEV4/6P5lBEgpxn/i3pGkAhIASc
         aeVM7ecU6BhttfRl2Fm+unU+Bb80emclG8jjFxV98O0We4eGKttZefM9CBKo1FjRlCck
         yU/qJF5u+eB5HIQYI5KRQhTSZcQqpL7a3e9NRb11/3CXgtDSFU+BZLrpNRHclYFoML3H
         elEpLGBQo4gO+3j0YY6q2M+ezoeCEuGil5iF5oiP3LN/EvdW1zex06DrFEmDTyihm3R8
         5v3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172009; x=1796776809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7Ll2sM0uFEixR8B/jbdGEoKLsEc39/xwwBXET/rBtQ=;
        b=OAo/221PePtpByOnRtATm/3IF232SJ+RMNmd2FmAm7ubv+Ruj/wGF2XL4tI3h0iJAZ
         N1eRLNdQNO8XsK+zXMc60yhPKEkO4SUQrDaEVyvwwguaHFbebBzMbcAxDbfT5SRZ7i2U
         mEQIx14xbHBqi7ErnKB4x7BKOE7QKjWiSa3N7hR8z7A13C1p9pcbWdYTsf5bFqLzRH9s
         zdvKMvF7yj/i9uo1k5DRPeobTl2a/A3ZIfyNbVyjVMgCc+guoLvfJJQhlDkDzB7LaY0e
         6v5yUkSuTa8zFV2AjjrGlBhQr602TfPoevzidoxO/AhryswHRIT9lgJrB9rL7zPx8pv+
         XPfA==
X-Forwarded-Encrypted: i=1; AL+hErFqxzZjzRALZlHfnXnhs67PwlFnKsBgMFTGg1kVwybwXJzt2qp+mLosMTMGC0DEvDlOsvX84oTPp5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BV5SRilin8yA4NXk+NCkzz3YMmGpMHbk5XZ9tX7GOmlnDS9br
	k09xd6SMRnOYmWH3pUATQrV2rPkNTmSWTkX3JK5PexXc9juNsf+zHon7ubCaR1iN7wEVgNiqMO5
	EcyipqlKX1po8qg==
X-Received: from jahd12.prod.google.com ([2002:a05:6638:86cc:b0:61b:3a7f:4e5e])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4fe3:b0:4b9:e6ab:d07a with SMTP id 5614622812f47-57a0a503358mr41224205b6e.26.1796172008690;
 Tue, 01 Dec 2026 16:40:08 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:46 +0000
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
Message-ID: <20261202003955.3607156-10-dmatlack@google.com>
Subject: [PATCH 09/18] selftests/liveupdate: Run tests in subdirectories from run-vmtests.sh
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

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..2460ac955511 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.911.g883d8bcb20-goog

