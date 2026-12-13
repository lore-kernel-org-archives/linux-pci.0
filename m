Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185297;
	b=oOu/QqryaWObQM/A4XPZXWnIOp2TX52FuL2cEmIS7tSXQmejOLwX+oaHMpnJ0zFgamXk
	 rgSzMVS4CdWOHlIg1b+zwz/YrEQaDy1qeURuh7SV5dUAjew2rZMrAV9l9dSlsMyx/xZCY
	 wtdq1y4nWoXr6qRYlFmd7b6kYTj624vyfayu77Iz0i0kGRt1bJFzIuf0pqIaVs5DXWuu/
	 d8TgWLhpPNEcJz+Ok4DBwI8Sb/F5GY2YkMZls97C0jce8MB1x4KJWXvLBgZhgeWVoIj6A
	 51PLYqsgnrc9UgaZYZGO4tiPCoLq8KgvrXGYVE6jpmQ9yt1vmSHnfr2mFLKKoVlUKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185297;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kuzDqXleyB07Cl/7Mfoi1bXB4wGIsEaDpqB+kn6xS80=;
	b=u8HSRBmlC0mW554sBpFYNdQyO4Cr4Jt8H1JtdmZRTf2+/dlCCe1OVZmjZel5gvtss90g
	 MbzOUfOBQY/mw/WeLmaY+tAck7nYR+UG/JnrXA7+rJ/pGWoXnEtnihNxD6RYA7CD0zVV7
	 /X43m6eirQ9dl3McxmIuAAb/3MVL64t9XBlz8smKWH2nVB/DfCKgiedi6BDpP+6yLcPv/
	 OOk77Y7epFmiYgw+BDPQweiV6Hm0c9I/rpSO1c+zy96b2IyQ494A5wJYhoxn6mIffqMBW
	 aZqvDR3vJl8/R6Vw16T8GUEtbbDHIigusq7IL0z9c6EAtcD84+71VdG/SGGd6azOjcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=catZP3dY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022A2606A68D;
	Sun, 13 Dec 2026 18:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=catZP3dY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CDC1F0156D;
	Sun, 13 Dec 2026 18:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185296;
	bh=kuzDqXleyB07Cl/7Mfoi1bXB4wGIsEaDpqB+kn6xS80=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=catZP3dY/BwIQgH7zI494GOj9M0dNZGVbeFszaNKlAwhpwFFTkA38ha6bBWvz2hUK
	 +/M+qzBNzucIDbTLE+IjsL1s26jIn83zqMcZajjWfkXEjk7oUO1D6yzUN3+e23En3d
	 oOn4AjWmgvELhBo9GeOAtmN9rIB2e1WGVXkUwyM544AtWPgAGkdXDa9YKFz3geDYfe
	 rqgXwmaO+HU9tSwjVB3WTaxdki8bmN1PtLlEnu0KnI6OaZM9FB4QH/JothwRaazdvj
	 mBtJR4pFgqDkf6VgO0XAT2CTI5JhlpTjNTe16Debm2YGlePBTBMHxDzyoklDiLXkY3
	 ccqLC32zYArdg==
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
Subject: Re: [PATCH 05/18] selftests/liveupdate: Build vmtest.sh's binaries
 with the Makefile
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-6-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-6-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527474.320979.3099810330618533089.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2020; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=e05z6xsBVZBPo3FjGG46tmIQhC0ZHjmBKLveG18LwWw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7/ZrmMjmKcSEMJIPC+MpakFOQ487jYbRTeq
 zlOucIeLP+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/wAKCRC7dyhM23N6
 3sMlD/96xCL7ZSWUV6B1SO2B5DL1yplnRai90LovFsdynjG+7tAZ4injiZWzS55abIFzp7l7S4M
 t/PWMhh2HUH3GpCm4tM95BD+t1TLa7wPUxtbt43pIWKNeepErMO8Vy8Qgm6m3BzCPf13S+/zl+v
 6ipw+fAs+wJ3HNZhCgvfO6o0J6YSU7DjKN1gaGcasnTD5ZbRu2xRMrfgYhE7aDXSZvu4eRxsntf
 p3W5lzQ112bQ3suQ0guOZHpdi5nfqoJUjF30lLReiCAd6zwP8ZvMvWPxU7K62Ur38HXi4RKEXWu
 ITF6Wd1PFcNyT2f7Doi56hrP53I4wgt9Imyhw5lz41EAdiEMTry2UWLEiVzzPbsDwW6dycrNSnT
 ab+VyL9GEVSIGPPGT8KkcE0jCJQiCgJd7C8HJ3O5PILggfmLSjgFVID6g5W2L9xmimnQjW/V3Zn
 5p0ZTL4MFTUEyPdD1WW1PqKGPFOFoahPKBFqgEQ8XHx8w6w+mRicmlWixDjOya8aA+vUEoQawD3
 kvqqiWUM3wMdECofH/5qYhBFD9CXhdZszmAJFHwJ8/Tz5MxiJWCEw08XbqkoFaTxz+fFIDmCyKd
 xObY8Yswev9c95qp+Q/co1mxvtcWKME03jeblxFF8eQyBqiyGyTMHfpvZT0My1aaU83Ts0omDH/
 UU3J5VcRN2WX3hA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace.
> 
> This leaves a single description of how the tests are built, so that
> any test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/vmtest.sh | 32 ++++++++------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
> index 6cbee44cd27e..b24a8bb774ca 100755
> --- a/tools/testing/selftests/liveupdate/vmtest.sh
> +++ b/tools/testing/selftests/liveupdate/vmtest.sh
> @@ -139,29 +139,23 @@ function mkinitrd() {
>  	local build_dir=$1
>  	local kernel_path=$2
>  	local test_name=$3
> +	local make_cmd=$4
> +	local output="$workspace_dir/build"
> +	local init="$output/init"
> +	local test_binary="$output/$test_name"
>  
> -	# Compile the test binary and the init process
> -	"$CROSS_COMPILE"gcc -static -O2 -nostdinc -nostdlib \
> -		-I "$headers_dir/include" \
> -		-I "$kernel_dir/tools/include/nolibc" \
> -		-I "$test_dir/lib/include" \
> -		-o "$workspace_dir/test_binary" \
> -		"$test_dir/$test_name.c" "$test_dir/lib/lu_utils.c"
> -
> -	"$CROSS_COMPILE"gcc -s -static -Os -nostdinc -nostdlib		\
> -			-fno-asynchronous-unwind-tables -fno-ident	\
> -			-fno-stack-protector				\
> -			-I "$headers_dir/include"			\
> -			-I "$kernel_dir/tools/include/nolibc"		\
> -			-o "$workspace_dir/init" "$test_dir/init.c"
> +	# Build the test binary and the init process

Don't we need 'rm -rf "$output"' not to break re-use of the same 
directories for different architectures:

./vmtest.sh -w /tmp/ws -k -t x86_64
./vmtest.sh -w /tmp/ws -k -t aarch64

-- 
Pasha

